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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelper"
import "LogUtil"
import "WeblisketSession"
import "StoreFrontInterface"
import "HashMap"
import "PageContext"
import "StoreFrontData"
import "StoreFrontFactory"
import "BasketInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class BasketHelper : TagHelper
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   JObject storeFrontInterface;
   HashMap propertiesHashMap;
   PageContext pageContext;
   int MAX;

   void jfields_BasketHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.MAX = 200;
   }
   BasketHelper jinit_BasketHelper_2(HashMap hashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      jinit_TagHelper_0();
      jfields_BasketHelper();
      {
        JString storeName;
        this.propertiesHashMap = hashMap;
        this.pageContext = pageContext;
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(this.propertiesHashMap.get_(jtemp1.NAME)));
        if (storeName != null) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        }
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
      }
      return this;
   }
   virtual Boolean isBasketEmpty()
   {
      JObject jtemp2;
      Integer jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject basket;
            jtemp2 = this.weblisketSession.getOrder();
            basket = ((JObject)((void * (*)(void *))JR_method(jtemp2, "getBasket"))(jtemp2));
            jtemp3 = ((Integer)((void * (*)(void *))JR_method(basket, "getNumberOfItems"))(basket));
            if (jtemp3.intValue() <= 0) {
                { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            } else {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isBasketEmpty()"), e);
            }
            return true;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void BasketHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


