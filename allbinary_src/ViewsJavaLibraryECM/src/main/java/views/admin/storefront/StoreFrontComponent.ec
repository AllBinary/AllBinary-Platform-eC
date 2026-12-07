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
// package views.admin.storefront
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "LogUtil"
import "StoreFrontInterface"
import "StoreFront"
import "HttpServletRequest"
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class StoreFrontComponent : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   JObject newStoreFrontInterface;

   void jfields_StoreFrontComponent()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreFrontComponent jinit_StoreFrontComponent_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      WeblisketSession jtemp2;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_StoreFrontComponent();
        jtemp1 = this.getPageContext();
        this.newStoreFrontInterface = ((JObject)((StoreFront { }).jinit_StoreFront_1_HttpServletRequest(((HttpServletRequest)(jtemp1.getRequest())))));
        if (((JString)((void * (*)(void *))JR_method(this.newStoreFrontInterface, "getName"))(this.newStoreFrontInterface)) == null) {
            jtemp2 = this.getWeblisketSession();
            ((void (*)(void *, void *))JR_method(this.newStoreFrontInterface, "setName"))(this.newStoreFrontInterface, jtemp2.getStoreName());
        }
      }
      return this;
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void StoreFrontComponent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


