package cadastroee.controller;

import cadastroee.model.Produto;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class ProdutoFacade implements ProdutoFacadeLocal {

    @PersistenceContext(unitName = "CadastroEE-ejbPU")
    private EntityManager em;

    protected EntityManager getEntityManager() {
        return em;
    }

    public ProdutoFacade() {
    }

    @Override
    public void create(Produto produto) {
        getEntityManager().persist(produto);
    }

    @Override
    public void edit(Produto produto) {
        getEntityManager().merge(produto);
    }

    @Override
    public void remove(Produto produto) {
        getEntityManager().remove(getEntityManager().merge(produto));
    }

    @Override
    public Produto find(Object id) {
        return getEntityManager().find(Produto.class, id);
    }

    @Override
    public List<Produto> findAll() {
        javax.persistence.criteria.CriteriaQuery cq = getEntityManager().getCriteriaBuilder().createQuery();
        cq.select(cq.from(Produto.class));
        return getEntityManager().createQuery(cq).getResultList();
    }

    @Override
    public List<Produto> findRange(int[] range) {
        javax.persistence.criteria.CriteriaQuery cq = getEntityManager().getCriteriaBuilder().createQuery();
        cq.select(cq.from(Produto.class));
        javax.persistence.Query q = getEntityManager().createQuery(cq);
        q.setMaxResults(range[1] - range[0] + 1);
        q.setFirstResult(range[0]);
        return q.getResultList();
    }

    @Override
    public int count() {
        javax.persistence.criteria.CriteriaQuery cq = getEntityManager().getCriteriaBuilder().createQuery();
        javax.persistence.criteria.Root<Produto> rt = cq.from(Produto.class);
        cq.select(getEntityManager().getCriteriaBuilder().count(rt));
        javax.persistence.Query q = getEntityManager().createQuery(cq);
        return ((Long) q.getSingleResult()).intValue();
    }
    
}
