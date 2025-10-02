/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Ex5_2;

import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.criteria.CriteriaBuilder;
import javax.persistence.criteria.CriteriaQuery;
import javax.persistence.criteria.Root;
import model.Student;

/**
 *
 * @author User
 */
public class StudentTable {
    
    private static StudentTable pf;
    
    private StudentTable() { }
    
    public static StudentTable getInstance() {
        if (pf == null) {
            pf = new StudentTable();
        }
        return pf;
    }
    
    public List<Student> queryAllStudents() {
        EntityManagerFactory emf = Persistence.createEntityManagerFactory("Ex5_2PU");
        EntityManager em = emf.createEntityManager();
        
        CriteriaBuilder builder = em.getCriteriaBuilder();
        CriteriaQuery<Student> criteria = builder.createQuery(Student.class);
        Root<Student> s = criteria.from(Student.class);
        criteria.select(s);
        return em.createQuery(criteria).getResultList();
    }
    
    public Student checkExistStudent(Class<Student> sc, Integer stuID) {
        EntityManagerFactory emf = Persistence.createEntityManagerFactory("Ex5_2PU");
        EntityManager em = emf.createEntityManager();   
        return em.find(sc, stuID);
    }
    
    public void insertStudent(Student st) {   
        persist(st);
    }

    public void persist(Object object) {
        EntityManagerFactory emf = Persistence.createEntityManagerFactory("Ex5_2PU");
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(object);
            em.getTransaction().commit();
        } catch (Exception e) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", e);
            em.getTransaction().rollback();
        } finally {
            em.close();
        }
    }    
}
