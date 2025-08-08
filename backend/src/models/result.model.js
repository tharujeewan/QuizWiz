// src/models/result.model.js

module.exports = (sequelize, DataTypes) => {
  const Result = sequelize.define('Result', {
    score: {
      type: DataTypes.INTEGER,
      allowNull: false,
    }
  }, {
    tableName: 'results'
  });

  return Result;
};