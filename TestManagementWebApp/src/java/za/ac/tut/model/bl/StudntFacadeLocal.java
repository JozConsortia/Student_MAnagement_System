/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package za.ac.tut.model.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.model.entity.Studnt;

/**
 *
 * @author Administrator
 */
@Local
public interface StudntFacadeLocal {

    void create(Studnt studnt);

    void edit(Studnt studnt);

    void remove(Studnt studnt);

    Studnt find(Object id);

    List<Studnt> findAll();

    List<Studnt> findRange(int[] range);

    int count();
    
    //JPQL - dynamic queries method
    List<Studnt> getAllWhoPassed();
    List<Studnt> getAllWhoFailed();
    Double passRate();
    Double averageMark();
    Studnt bestStudent();
    List<Studnt> getWithRange(Integer min, Integer max);
}
