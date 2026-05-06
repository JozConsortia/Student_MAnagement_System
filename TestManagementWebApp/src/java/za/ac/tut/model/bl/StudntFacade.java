/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package za.ac.tut.model.bl;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.model.entity.Studnt;

/**
 *
 * @author Administrator
 */
@Stateless
public class StudntFacade extends AbstractFacade<Studnt> implements StudntFacadeLocal {

    @PersistenceContext(unitName = "TestManagementWebAppPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public StudntFacade() {
        super(Studnt.class);
    }

    @Override
    public List<Studnt> getAllWhoPassed() {
        String myString = "SELECT s FROM Studnt s WHERE s.mark >= 50";
        Query query = em.createQuery(myString);
        List<Studnt> students = query.getResultList();
        return students;
    }

    @Override
    public List<Studnt> getAllWhoFailed() {
        String myString = "SELECT s FROM Studnt s WHERE s.mark < 50";
        Query query = em.createQuery(myString);
        List<Studnt> students = query.getResultList();
        return students;
    }

    @Override
    public Double passRate() {
        String countStudnets = "SELECT COUNT(s) FROM Studnt s";
        String calcPassed= "SELECT COUNT(s) FROM Studnt s WHERE s.mark >= 50";
        
        Query query1 = em.createQuery(countStudnets);
        Long numOfStudents = (Long) query1.getSingleResult();
        Query query2 = em.createQuery(calcPassed);
        Long numOfPassed = (Long)query2.getSingleResult();
        
        Double passRate = Math.floor((numOfPassed * 100.0)/ numOfStudents);
        return passRate;
    }

    @Override
    public Double averageMark() {
        String aveStr = "SELECT AVG(s.mark) FROM Studnt s";
        Query query =em.createQuery(aveStr);
        Double averageMark = (Double)query.getSingleResult();
        return averageMark;
    }

    @Override
    public Studnt bestStudent() {
        String jspqlQuery = "SELECT s FROM Studnt s WHERE s.mark = (SELECT MAX(b.mark) FROM Studnt b)";
        Query query = em.createQuery(jspqlQuery);
        Studnt student = (Studnt)query.getSingleResult();
        return student;
    }

    @Override
    public List<Studnt> getWithRange(Integer min, Integer max) {
        String myString = "SELECT s FROM Studnt s WHERE s.mark >= ?1 AND s.mark <= ?2";
        Query query = em.createQuery(myString);
        query.setParameter(1, min);
        query.setParameter(2, max);
        List<Studnt> students = query.getResultList();
        return students;
    }
}