package com.example.proyecto_tercer_semestre_backend.repository

import com.example.proyecto_tercer_semestre_backend.model.Users
import org.springframework.data.jpa.repository.JpaRepository
import org.springframework.data.jpa.repository.Query
import org.springframework.stereotype.Repository

@Repository
interface UsersRepository:JpaRepository <Users, Int> {
    fun findById(id: Int?):Users?
    fun findByIdSkill(idSkills: Int?): List<Users>

    @Query("select u.id from Users u")
    fun findAllIds(): List<Int>
}