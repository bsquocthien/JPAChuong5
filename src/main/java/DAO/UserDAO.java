package DAO;

import Users.User;
import Utils.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class UserDAO {
    private EntityManager em = JpaUtils.getEntityManager();
    public List<User> getAll(){
        return em.createQuery("SELECT u FROM User u", User.class).getResultList();
    }
    public User login(String email, String matKhau){
        EntityManager em = JpaUtils.getEntityManager();
        try
        {
            String sql = "SELECT u FROM User u WHERE u.email = :email and u.matKhau = :matKhau";
            TypedQuery<User> query = em.createQuery(sql, User.class);
            query.setParameter("email", email);
            query.setParameter("matKhau", matKhau);
            return query.getSingleResult();
        }
        catch (Exception e)
        {
            e.getMessage();
        }
        return null;
    }

    public void delete(User user){
        em.remove(user);
    }
    // create findById functional
    public User findById(int id){
        return em.find(User.class, id);
    }

    public User findByIdWithDanhGias(int id) {
        String jpql = "SELECT DISTINCT u FROM User u LEFT JOIN FETCH u.danhGias " +
                "WHERE u.idNguoiDung = :id";
        return em.createQuery(jpql, User.class)
                .setParameter("id", id)
                .getSingleResult();
    }

}
