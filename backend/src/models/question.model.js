// src/models/question.model.js

module.exports = (sequelize, DataTypes) => {
  const Question = sequelize.define('Question', {
    text: {
      type: DataTypes.STRING,
      allowNull: false,
    }
  }, {
    tableName: 'questions'
  });

  return Question;
};