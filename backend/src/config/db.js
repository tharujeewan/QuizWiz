const { Sequelize } = require('sequelize');
require('dotenv').config();

// Create Sequelize instance
const sequelize = new Sequelize(
  process.env.DB_NAME,     // quizdb
  process.env.DB_USER,     // your postgres username
  process.env.DB_PASSWORD, // 0772
  {
    host: process.env.DB_HOST || 'localhost',
    dialect: 'postgres',
    port: process.env.DB_PORT || 5432,
    logging: false, // Set to true if you want SQL logs
  }
);

module.exports = sequelize;
