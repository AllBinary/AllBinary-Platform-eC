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
// package org.allbinary.business.context.modules.storefront
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "LogUtil"
import "StoreFrontInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "HashMap"
import "StoreFrontData"
import "BasketData"
import "ModDomHelper"
import "Node"
import "Document"

public class StoreFrontView : JObject
{
public:
   LogUtil logUtil;
   JObject storeFrontInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_StoreFrontView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreFrontView jinit_StoreFrontView_1(JObject storeFrontInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_StoreFrontView();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Constructing: StoreFrontView for: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)))), this, commonStrings.GET_INSTANCE);
        }
        this.storeFrontInterface = storeFrontInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
        HashMap hashMap;
        StoreFrontData storeFrontData;
        Node node;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.storeFrontInterface, "toHashMap"))(this.storeFrontInterface));
        storeFrontData = StoreFrontData_getInstance();
        hashMap.put(storeFrontData.CURRENTHOMEHOSTNAME, ((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHomeHostName"))(this.storeFrontInterface)));
        hashMap.put(storeFrontData.CURRENTHOMEHOSTNAMEPATH, ((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHomeHostNamePath"))(this.storeFrontInterface)));
        hashMap.put(storeFrontData.CURRENTHOSTNAME, ((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHostName"))(this.storeFrontInterface)));
        hashMap.put(storeFrontData.CURRENTHOSTNAMEPATH, ((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHostNamePath"))(this.storeFrontInterface)));
        hashMap.put((BasketData_jclinit(), BasketData_NAME), ((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getBasketName"))(this.storeFrontInterface)));
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, storeFrontData.NAME, hashMap);
        return node;
   }
};


void StoreFrontView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


