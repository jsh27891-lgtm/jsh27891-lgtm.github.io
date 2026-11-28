---
title: "Q-learning에서 Q값은 무엇을 의미하는가?"
description: "한 번의 상태 전이를 따라가며 행동 가치, 갱신 목표, 종료 상태의 관계를 살펴봅니다."
categories: [Artificial Intelligence, Reinforcement Learning]
tags: [q-learning, 강화학습, python]
math: true
toc: true
---

## 같은 보상을 받는 두 행동

갈림길에서 왼쪽과 오른쪽 중 하나를 고른다고 하자. 어느 쪽이든 첫걸음의 보상은 0이지만 왼쪽 길을 택하면 다음 걸음에 목표에 닿을 수 있다. 첫 보상만으로는 이 차이를 표현할 수 없다.

상태 $$s$$에서 행동 $$a$$를 한 뒤 정책 $$\pi$$를 따를 때, 앞으로 받을 보상들을 시간에 따라 할인해 더한 값의 **기댓값**이 행동 가치 $$Q^\pi(s,a)$$다. 여기서 정책은 상태마다 다음 행동을 고르는 규칙이다. Q-learning의 표에 저장하는 $$Q(s,a)$$는 이후에 최선의 행동을 고를 때의 가치 $$Q^*(s,a)$$에 대한 현재 추정치다.

## 한 번의 경험으로 갱신하기

행동 하나를 취해 받은 보상과 다음 상태를 관찰하면, 표에서 방금 방문한 칸을 다음과 같이 고친다.

$$
Q(s,a) \leftarrow Q(s,a) + \alpha
\left[r + \gamma \max_{a'} Q(s',a') - Q(s,a)\right]
$$

| 기호 | 의미 |
| --- | --- |
| $$s,\ a$$ | 행동을 하기 전의 상태와 실제 선택한 행동 |
| $$r,\ s'$$ | 그 행동으로 받은 보상과 도착한 상태 |
| $$a'$$ | 다음 상태에서 선택할 수 있는 행동 |
| $$\max_{a'} Q(s',a')$$ | 다음 상태에서 가능한 행동 중 현재 추정 가치의 최댓값 |
| $$\gamma$$ | 할인율. 0이면 이번 보상만 반영하고, 1에 가까울수록 미래 보상의 비중이 커진다. |
| $$\alpha$$ | 학습률. 0이면 기존 값을 유지하고, 1이면 이번 목표값으로 교체한다. |

대괄호 안은 **이번 목표값과 기존 추정치의 차이**다. 왼쪽 길의 기존 값이 1이고 다음 상태에서 가장 큰 값이 2라고 해 보자. 이번 보상이 0, 할인율이 0.9라면 목표값은 1.8이다. 학습률 0.5로 차이 0.8의 절반만 반영하면 새 값은 1.4가 된다.

## Python으로 표의 한 칸 바꾸기

다음 예제에서 표의 바깥 키는 상태, 안쪽 키는 그 상태에서 가능한 행동이다. 환경이 **종료 상태**에 도달한 경우에는 다음 행동이 없으므로 목표값으로 이번 보상만 쓴다.

~~~python
def update_q(table, state, action, reward, next_state, *, terminated,
             alpha=0.5, gamma=0.9):
    current = table[state][action]
    target = reward
    if not terminated:
        target += gamma * max(table[next_state].values())
    table[state][action] = current + alpha * (target - current)
    return table[state][action]


q = {"갈림길": {"왼쪽": 1.0, "오른쪽": 0.0}, "목표 앞": {"전진": 2.0}}
update_q(q, "갈림길", "왼쪽", 0.0, "목표 앞", terminated=False)
update_q(q, "목표 앞", "전진", 3.0, "도착", terminated=True)
~~~

첫 호출은 위의 손계산을 코드로 옮긴 것이다. 두 번째 호출에서는 종료 상태인 ‘도착’의 행을 조회할 필요가 없다. 탐험을 위해 다음에 다른 행동을 택하더라도, 첫 호출의 목표값을 계산할 때는 가능한 행동 중 가장 큰 추정치를 쓴다.

## 참고자료

- Watkins와 Dayan의 원 논문은 Q-learning의 갱신 규칙과 수렴 조건을 설명한다. [Q-learning (1992)](https://doi.org/10.1007/BF00992698)
- Sutton과 Barto의 교재 6.5절은 Q-learning을 오프폴리시 시간차 학습으로 설명한다. [Reinforcement Learning: An Introduction, 2판](https://mitpress.mit.edu/9780262039246/reinforcement-learning/)
