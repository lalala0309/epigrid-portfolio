// Client HTTP cho xác thực trực tiếp qua user-service.
import { USER_SERVICE_URL } from "./baseUrl.js";
import axios from "axios";

const API_URL = `${USER_SERVICE_URL}/api/auth`;

export const register = (data) =>
    axios.post(`${API_URL}/register`, data);

export const login = (data) =>
    axios.post(`${API_URL}/login`, data);
