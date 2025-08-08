// src/models/option.model.js

module.exports = (sequelize, DataTypes) => {
  const Option = sequelize.define('Option', {
    text: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    isCorrect: {
      type: DataTypes.BOOLEAN,
      allowNull: false,
      defaultValue: false
    }
  }, {
    tableName: 'options',
    timestamps: false
  });

  return Option;
};