/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.users
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreFrontUsersStatisticsInterface"
import "HashMap"
import "StdUtil"
import "UserEntityFactory"
import "UserEntityInterface"
import "BasicArrayList"
import "UserInterface"
import "UserRole"
import "StoreFrontInterface"
import "StoreFrontUsersStatisticsData"
import "Set"

public class StoreFrontUsersStatistics : JObject
{
public:
   Long totalNumberOfUsers;
   HashMap totalUsersByRoleHashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreFrontUsersStatisticsInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   StoreFrontUsersStatistics jinit_StoreFrontUsersStatistics_1(JObject storeFrontInterface)
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      {
        JObject userEntityInterface;
        BasicArrayList userVector;
        int size;
        jtemp1 = StdUtil_getInstance();
        this.totalUsersByRoleHashMap = jtemp1.createHashMap();
        userEntityInterface = UserEntityFactory_getInstance();
        userVector = ((BasicArrayList)((void * (*)(void *))JR_method(userEntityInterface, "getCustomers"))(userEntityInterface));
        this.totalNumberOfUsers = (Long { }).jinit_Long_1(userVector.size());
        size = userVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject userInterface;
            UserRole nextUserRole;
            Long currentNumberOfUsersForRole;
            userInterface = ((JObject)(userVector.get_(index)));
            nextUserRole = ((UserRole)((void * (*)(void *))JR_method(userInterface, "getRole"))(userInterface));
            currentNumberOfUsersForRole = this.getNewTotal(nextUserRole);
            this.totalUsersByRoleHashMap.put(nextUserRole, currentNumberOfUsersForRole);
        } }
      }
      return this;
   }
   Long getNewTotal(UserRole userRole)
   {
        Long numberOfUsersForRoleLong;
        numberOfUsersForRoleLong = ((Long)(this.totalUsersByRoleHashMap.get_(userRole)));
        if (numberOfUsersForRoleLong == null) {
            numberOfUsersForRoleLong = (Long { }).jinit_Long_1(0);
        }
        return (Long { }).jinit_Long_1(numberOfUsersForRoleLong.longValue() + 1);
   }
   virtual Long getNumberOfUsers()
   {
        return this.totalNumberOfUsers;
   }
   virtual Long getNumberOfUsersByRole(JString role)
   {
        Long totalForRole;
        totalForRole = ((Long)(this.totalUsersByRoleHashMap.get_(role)));
        return totalForRole;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp2;
      StoreFrontUsersStatisticsData jtemp3;
      Long jtemp4;
        HashMap hashMap;
        JObject setOfUserRoles;
        UserRole nextUserRole;
        JObject * userRoleArray;
        int size;
        jtemp2 = StdUtil_getInstance();
        hashMap = jtemp2.createHashMap();
        jtemp3 = StoreFrontUsersStatisticsData_getInstance();
        jtemp4 = this.getNumberOfUsers();
        hashMap.put(jtemp3.NUMBEROFUSERS, jtemp4.toString());
        setOfUserRoles = this.totalUsersByRoleHashMap.keySet();
        nextUserRole = null;
        userRoleArray = ((JObject *)((void * (*)(void *))JR_method(setOfUserRoles, "toArray"))(setOfUserRoles));
        size = JR_len(userRoleArray);
        { int index; for (index = 0; index < size; index++) {
            Long totalForRole;
            nextUserRole = ((UserRole)(userRoleArray[index]));
            totalForRole = ((Long)(this.totalUsersByRoleHashMap.get_(nextUserRole)));
            hashMap.put(nextUserRole.toString(), totalForRole.toString());
        } }
        return hashMap;
   }
   virtual BasicArrayList toVector()
   {
        return null;
   }
   virtual JObject getKey()
   {
        return null;
   }
};


void StoreFrontUsersStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


