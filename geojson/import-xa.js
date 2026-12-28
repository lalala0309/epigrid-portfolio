// Import danh mục xã từ GeoJSON GADM vào bảng khu_vuc.
const fs = require("fs");
const path = require("path");
const mysql = require("mysql2/promise");

// Hàm chuẩn hoá dữ liệu
function normalizeName(name) {
    return name
        .normalize("NFC")
        .replace(/(?!^)(\p{Lu})/gu, " $1")
        .replace(/\s*-\s*/g, " - ")
        .replace(/\s+/g, " ")
        .trim();
}

async function run() {
    if (!process.env.EPIGRID_DB_USER || process.env.EPIGRID_DB_PASSWORD === undefined) {
        throw new Error("Thiếu EPIGRID_DB_USER hoặc EPIGRID_DB_PASSWORD");
    }

    // Kết nổi cơ sở dữ liệu
    const conn = await mysql.createConnection({
        host: process.env.EPIGRID_GEO_DB_HOST || "localhost",
        port: Number(process.env.EPIGRID_GEO_DB_PORT || 3306),
        user: process.env.EPIGRID_DB_USER,
        password: process.env.EPIGRID_DB_PASSWORD,
        database: process.env.EPIGRID_GEO_DB_NAME || "db_khu_vuc"
    });

    // Đọc và phần tích dữ liệu, chuẩn sang object để xử lý
    const raw = fs.readFileSync(path.join(__dirname, "gadm41_VNM_3.json"), "utf8");
    const geo = JSON.parse(raw);

    for (const feature of geo.features) {
        const props = feature.properties;

        // mã huyện, mã xã và tên xã mỗi lần lặp
        const districtGADM = props.GID_2;  // ví dụ: VNM.1.1_1
        const wardGADM = props.GID_3;      // ví dụ: VNM.1.1.3_1
        const ten = normalizeName(props.NAME_3);

        // Tìm huyện cha dùng làm maKhuVuc cho xã
        const [rows] = await conn.execute(
            `SELECT maKhuVuc 
             FROM khu_vuc 
             WHERE maGADM = ? AND capDo = 'HUYEN'`,
            [districtGADM]
        );

        // Xử lý khi không tìm thấy huyện
        if (rows.length === 0) {
            console.log("Không tìm thấy huyện:", districtGADM);
            continue;
        }

        const parentId = rows[0].maKhuVuc;

        // insert xã
        await conn.execute(
            `INSERT INTO khu_vuc 
             (maGADM, tenKhuVuc, capDo, maKhuVucCha)
             VALUES (?, ?, 'XA', ?)
             ON DUPLICATE KEY UPDATE tenKhuVuc = VALUES(tenKhuVuc)`,
            [wardGADM, ten, parentId]
        );

        console.log("Inserted XA:", wardGADM, ten);
    }

    console.log("DONE IMPORT XÃ!");
    await conn.end();
}

run();