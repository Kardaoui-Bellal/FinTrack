package com.example.service;

import com.example.models.Role;
import com.example.models.Utilisateur;
import com.example.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class AdminService {

    public List<Utilisateur> getTousLesUtilisateurs() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Utilisateur u ORDER BY u.id ASC", Utilisateur.class)
                    .getResultList();
        }
    }

    public long compterUtilisateurs() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Long count = session.createQuery("SELECT COUNT(u) FROM Utilisateur u", Long.class).uniqueResult();
            return count != null ? count : 0L;
        }
    }

    public long compterComptes() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Long count = session.createQuery("SELECT COUNT(c) FROM Compte c", Long.class).uniqueResult();
            return count != null ? count : 0L;
        }
    }

    public long compterTransactions() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Long count = session.createQuery("SELECT COUNT(t) FROM Transaction t", Long.class).uniqueResult();
            return count != null ? count : 0L;
        }
    }

    public void basculerStatutUtilisateur(Long userId) throws Exception {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Utilisateur u = session.get(Utilisateur.class, userId);
            if (u != null) {
                u.setActif(!u.isActif());
                session.merge(u);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    public void changerRoleUtilisateur(Long userId, Role nouveauRole) throws Exception {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Utilisateur u = session.get(Utilisateur.class, userId);
            if (u != null) {
                u.setRole(nouveauRole);
                session.merge(u);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    public void supprimerUtilisateur(Long userId) throws Exception {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Utilisateur u = session.get(Utilisateur.class, userId);
            if (u != null) {
                session.remove(u);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }
}