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
// package org.allbinary.business.context.modules.storefront.statistics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "StoreFrontStatisticsInterface"
import "UserRole"
import "StoreFrontStatisticsData"
import "Node"
import "StoreFrontAdvertisementsStatisticsInterface"
import "StoreFrontAdvertisementsStatisticsView"
import "StoreFrontInventoryStatisticsInterface"
import "StoreFrontInventoryStatisticsView"
import "StoreFrontOrdersHistoryStatisticsInterface"
import "StoreFrontOrdersHistoryStatisticsView"
import "UserRoleFactory"
import "StoreFrontUsersStatisticsInterface"
import "StoreFrontUsersStatisticsView"
import "Document"

public class RealTimeStoreFrontStatisticsView : JObject
{
public:
   JObject storeFrontStatisticsInterface;
   UserRole userRole;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   RealTimeStoreFrontStatisticsView jinit_RealTimeStoreFrontStatisticsView_2(JObject storeFrontStatisticsInterface, UserRole userRole)
   {
      jinit_JObject_0();
      {
        this.storeFrontStatisticsInterface = storeFrontStatisticsInterface;
        this.userRole = userRole;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StoreFrontStatisticsData jtemp1;
      UserRoleFactory jtemp2;
        Node node;
        JObject storeFrontAdvertisementsStatisticsInterface;
        JObject storeFrontAdvertisementsStatisticsDomNodeInterface;
        JObject storeFrontInventoryStatisticsInterface;
        JObject storeFrontInventoryStatisticsDomNodeInterface;
        JObject storeFrontOrdersHistoryStatisticsInterface;
        JObject storeFrontOrdersHistoryStatisticsDomNodeInterface;
        jtemp1 = StoreFrontStatisticsData_getInstance();
        node = document.createElement(jtemp1.NAME);
        storeFrontAdvertisementsStatisticsInterface = ((JObject)((void * (*)(void *))JR_method(this.storeFrontStatisticsInterface, "getAdvertisements"))(this.storeFrontStatisticsInterface));
        storeFrontAdvertisementsStatisticsDomNodeInterface = (StoreFrontAdvertisementsStatisticsView { }).jinit_StoreFrontAdvertisementsStatisticsView_1(storeFrontAdvertisementsStatisticsInterface);
        node.appendChild(((Node)((void * (*)(void *, void *))JR_method(storeFrontAdvertisementsStatisticsDomNodeInterface, "toXmlNode"))(storeFrontAdvertisementsStatisticsDomNodeInterface, document)));
        storeFrontInventoryStatisticsInterface = ((JObject)((void * (*)(void *))JR_method(this.storeFrontStatisticsInterface, "getInventory"))(this.storeFrontStatisticsInterface));
        storeFrontInventoryStatisticsDomNodeInterface = (StoreFrontInventoryStatisticsView { }).jinit_StoreFrontInventoryStatisticsView_1(storeFrontInventoryStatisticsInterface);
        node.appendChild(((Node)((void * (*)(void *, void *))JR_method(storeFrontInventoryStatisticsDomNodeInterface, "toXmlNode"))(storeFrontInventoryStatisticsDomNodeInterface, document)));
        storeFrontOrdersHistoryStatisticsInterface = ((JObject)((void * (*)(void *))JR_method(this.storeFrontStatisticsInterface, "getOrders"))(this.storeFrontStatisticsInterface));
        storeFrontOrdersHistoryStatisticsDomNodeInterface = (StoreFrontOrdersHistoryStatisticsView { }).jinit_StoreFrontOrdersHistoryStatisticsView_1(storeFrontOrdersHistoryStatisticsInterface);
        node.appendChild(((Node)((void * (*)(void *, void *))JR_method(storeFrontOrdersHistoryStatisticsDomNodeInterface, "toXmlNode"))(storeFrontOrdersHistoryStatisticsDomNodeInterface, document)));
        jtemp2 = UserRoleFactory_getInstance();
        if (this.userRole == jtemp2.ADMINISTRATOR) {
            JObject storeFrontUsersStatisticsInterface;
            JObject storeFrontUsersStatisticsDomNodeInterface;
            storeFrontUsersStatisticsInterface = ((JObject)((void * (*)(void *))JR_method(this.storeFrontStatisticsInterface, "getUsers"))(this.storeFrontStatisticsInterface));
            storeFrontUsersStatisticsDomNodeInterface = (StoreFrontUsersStatisticsView { }).jinit_StoreFrontUsersStatisticsView_1(storeFrontUsersStatisticsInterface);
            node.appendChild(((Node)((void * (*)(void *, void *))JR_method(storeFrontUsersStatisticsDomNodeInterface, "toXmlNode"))(storeFrontUsersStatisticsDomNodeInterface, document)));
        }
        return node;
   }
};


void RealTimeStoreFrontStatisticsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


