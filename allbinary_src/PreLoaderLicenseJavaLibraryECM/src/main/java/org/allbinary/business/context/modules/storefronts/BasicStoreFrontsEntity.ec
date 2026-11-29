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
// package org.allbinary.business.context.modules.storefronts
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InitSql"
import "LogUtil"
import "UserDbInitInfo"
import "StdUtil"
import "HashMap"
import "StoreFrontData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicStoreFront"
import "BasicStoreFrontInterface"

public class BasicStoreFrontsEntity : InitSql
{
public:
   LogUtil logUtil;
   JString tableName;

   void jfields_BasicStoreFrontsEntity()
   {
    this.logUtil = LogUtil_getInstance();
    this.tableName = JR_lit("storefronts");
   }
   BasicStoreFrontsEntity jinit_BasicStoreFrontsEntity_0()
   {
      {
        jinit_InitSql_1((UserDbInitInfo { }).jinit_UserDbInitInfo_0());
        jfields_BasicStoreFrontsEntity();
        this.setTable(this.tableName);
      }
      return this;
   }
   virtual JObject getStoreFrontInterface(JString name)
   {
      StdUtil jtemp1;
      StoreFrontData jtemp2;
      LogConfigTypeFactory jtemp3;
        HashMap keysAndValues;
        HashMap storeHashMap;
        jtemp1 = StdUtil_getInstance();
        keysAndValues = jtemp1.createHashMap();
        jtemp2 = StoreFrontData_getInstance();
        keysAndValues.put(jtemp2.NAME, name);
        storeHashMap = InitSql::getRow(keysAndValues);
        if (storeHashMap == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Such Store: ")), JR_ofString(name))));
        }
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.FACTORYERROR)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("StoreFront: ")), JR_ofString(storeHashMap.toString())), this, JR_lit("getStore()"));
        }
        return ((JObject)((BasicStoreFront { }).jinit_BasicStoreFront_1(storeHashMap)));
   }
};


void BasicStoreFrontsEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


