/// 성별 열거형
enum Sex { male, female, other }

/// 활동 수준 열거형
enum ActivityLevel {
  sedentary, // 좌식 생활
  lightlyActive, // 가벼운 활동
  moderatelyActive, // 보통 활동
  veryActive, // 매우 활동적
  athlete, // 운동선수
}

/// 식사 시간대 열거형
enum MealSlot {
  breakfast, // 아침
  lunch, // 점심
  dinner, // 저녁
  snack, // 간식
}

/// 목표 타입 열거형
enum GoalType {
  weightLoss, // 감량
  weightMaintain, // 유지
  weightGain, // 증량
}
