class_name Character extends CharacterBody2D

enum State {IDLE, WALK, RUN, ATTACK, HURT, DEATH}

@onready var animation = $AnimatedSprite2D
@onready var collision = $CollisionShape2D
@onready var attack = $Attack
@onready var health_component = $HealthComponent

var target : HealthComponent
