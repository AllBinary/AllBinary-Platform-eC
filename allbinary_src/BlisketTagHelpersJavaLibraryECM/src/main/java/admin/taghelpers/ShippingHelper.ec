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
import "HttpServletRequest"
import "StoreFrontData"
import "StoreFrontFactory"
import "ShippingMethodData"
import "OrderInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class ShippingHelper : TagHelper
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   JObject storeFrontInterface;
   HashMap propertiesHashMap;
   PageContext pageContext;
   HttpServletRequest request;
   JString shippingType;

   void jfields_ShippingHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ShippingHelper jinit_ShippingHelper_2(HashMap hashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      jinit_TagHelper_0();
      jfields_ShippingHelper();
      {
        JString storeName;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(hashMap.get_(jtemp1.NAME)));
        if (storeName != null) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        }
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.shippingType = this.request.getParameter((ShippingMethodData_jclinit(), ShippingMethodData_NAME));
   }
   virtual JString setShippingType()
   {
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            JObject order;
            success = JR_lit("Successfully Set Shipping Type");
            order = this.weblisketSession.getOrder();
            ((void (*)(void *, void *))JR_method(order, "setShippingMethod"))(order, this.shippingType);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("setShippingType()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to view Shipping Type");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setShippingType()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void ShippingHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


