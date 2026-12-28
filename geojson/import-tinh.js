// Import danh mục tỉnh/thành từ GeoJSON GADM vào bảng khu_vuc.
const fs = require("fs");
const path = require("path");
const mysql = require("mysql2/promise");

// Chuẩn hóa tên tỉnh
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

    const conn = await mysql.createConnection({
        host: process.env.EPIGRID_GEO_DB_HOST || "localhost",
        port: Number(process.env.EPIGRID_GEO_DB_PORT || 3306),
        user: process.env.EPIGRID_DB_USER,
        password: process.env.EPIGRID_DB_PASSWORD,
        database: process.env.EPIGRID_GEO_DB_NAME || "db_khu_vuc"
    });

    const raw = fs.readFileSync(path.join(__dirname, "gadm41_VNM_1.json"), "utf8");
    const geo = JSON.parse(raw);

    for (const feature of geo.features) {

        const props = feature.properties;
        const maGADM = props.GID_1;
        const ten = normalizeName(props.NAME_1);

        await conn.execute(
            `INSERT INTO khu_vuc 
             (maGADM, tenKhuVuc, capDo, maKhuVucCha)
             VALUES (?, ?, 'TINH', NULL)
             ON DUPLICATE KEY UPDATE 
                 tenKhuVuc = VALUES(tenKhuVuc)`,
            [maGADM, ten]
        );

        console.log("Inserted TINH:", maGADM, ten);
    }

    console.log("DONE IMPORT TỈNH!");
    await conn.end();
}

run();