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
// package admin.tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTagSupport"
import "LogUtil"
import "HashMap"
import "BasketHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasketRequestHelperFactory"
import "StdUtil"
import "StoreFrontData"
import "BasketData"
import "AbResponseHandler"
import "JspTagException"

public class BasketTag : CustomTagSupport
{
public:
   LogUtil logUtil;
   JString command;
   JString storeName;
   HashMap propertiesHashMap;

   void jfields_BasketTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasketTag jinit_BasketTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_BasketTag();
      {
      }
      return this;
   }
   virtual void setCommand(JString command)
   {
        this.command = command;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   bool isBasketEmpty()
   {
      BasketHelperFactory jtemp1;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            Method method;
            Boolean emptyBoolean;
            jtemp1 = (BasketHelperFactory { }).jinit_BasketHelperFactory_0();
            anyType = jtemp1.getInstance2(this.propertiesHashMap, this.pageContext);
            
            method = JR_getClass(anyType).getMethod(JR_lit("isBasketEmpty"), null);
            emptyBoolean = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = emptyBoolean.booleanValue(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("isBasketEmpty()"), e);
            }
            return true;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   bool addItemToBasket()
   {
      BasketRequestHelperFactory jtemp4;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject anyType;
            Method method;
            Boolean emptyBoolean;
            jtemp4 = (BasketRequestHelperFactory { }).jinit_BasketRequestHelperFactory_0();
            anyType = jtemp4.getInstance2(this.propertiesHashMap, this.pageContext);
            
            method = JR_getClass(anyType).getMethod(JR_lit("addItemToBasket"), null);
            emptyBoolean = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = emptyBoolean.booleanValue(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            JR_throw(e);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to add item from Basket");
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("addItemToBasket()"), e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   bool removeItemFromBasket()
   {
      BasketRequestHelperFactory jtemp7;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject anyType;
            Method method;
            Boolean emptyBoolean;
            jtemp7 = (BasketRequestHelperFactory { }).jinit_BasketRequestHelperFactory_0();
            anyType = jtemp7.getInstance2(this.propertiesHashMap, this.pageContext);
            
            method = JR_getClass(anyType).getMethod(JR_lit("removeItemFromBasket"), null);
            emptyBoolean = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = emptyBoolean.booleanValue(); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            JR_throw(e);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to remove item from Basket");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("removeItemFromBasket()"), e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   bool adjustBasket()
   {
      BasketRequestHelperFactory jtemp10;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject anyType;
            Method method;
            Boolean emptyBoolean;
            jtemp10 = (BasketRequestHelperFactory { }).jinit_BasketRequestHelperFactory_0();
            anyType = jtemp10.getInstance2(this.propertiesHashMap, this.pageContext);
            
            method = JR_getClass(anyType).getMethod(JR_lit("adjustBasket"), null);
            emptyBoolean = ((Boolean)(method.invoke(anyType, null)));
            { bool jreturnValue = emptyBoolean.booleanValue(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught4;
            JR_throw(e);
            }
            else if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to Adjust Basket");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("adjustBasket()"), e);
            }
            return false;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual int doStartTag()
   {
      StdUtil jtemp13;
      StoreFrontData jtemp14;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            if (this.command != null) {
                jtemp13 = StdUtil_getInstance();
                this.propertiesHashMap = jtemp13.createHashMap();
                jtemp14 = StoreFrontData_getInstance();
                this.propertiesHashMap.put(jtemp14.NAME, this.storeName);
                if (this.command.compareTo((BasketData_jclinit(), BasketData_INSERT)) == 0) {
                    if (!this.addItemToBasket()) {
                        
                        this.pageContext.getOut().println(JR_lit("Item is not currently being sold.<p/>"));
                    }
                } else if (this.command.compareTo((BasketData_jclinit(), BasketData_DELETE)) == 0) {
                    this.removeItemFromBasket();
                } else if (this.command.compareTo((BasketData_jclinit(), BasketData_ADJUST)) == 0) {
                    this.adjustBasket();
                } else if (this.command.compareTo((BasketData_jclinit(), BasketData_ISEMPTY)) == 0) {
                    if (this.isBasketEmpty()) {
                        { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry5); return jreturnValue; }
                    } else {
                        { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry5); return jreturnValue; }
                    }
                }
            }
            { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught5;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
};


void BasketTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


