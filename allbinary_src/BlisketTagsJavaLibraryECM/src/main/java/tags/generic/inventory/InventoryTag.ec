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
// package tags.generic.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreValidationTransformTag"
import "LogUtil"
import "InventoryHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class InventoryTag : StoreValidationTransformTag
{
public:
   LogUtil logUtil;

   void jfields_InventoryTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InventoryTag jinit_InventoryTag_0()
   {
      {
        jinit_StoreValidationTransformTag_0();
        jfields_InventoryTag();
      }
      return this;
   }
   void search()
   {
      InventoryHelperFactory jtemp1;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp1 = (InventoryHelperFactory { }).jinit_InventoryHelperFactory_0();
            anyType = jtemp1.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("search"), null);
            result = ((JString)(method.invoke(anyType, null)));
            
            this.pageContext.getOut().print(result);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to search Inventory by keyword");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("search()"), e);
            }
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                
                this.pageContext.getOut().print(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br>"))));
                
                this.pageContext.getOut().print(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Exception: ")), JR_ofObject(e))), JR_ofString(JR_lit("<br>"))));
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e2 = (Exception)jcaught2;
                jtemp6 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.LICENSINGERROR)) {
                    this.logUtil.put(JR_lit("Exception in Exception Handling"), this, JR_lit("search()"), e);
                }
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void viewSummary()
   {
      InventoryHelperFactory jtemp7;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            Method method;
            JString result;
            jtemp7 = (InventoryHelperFactory { }).jinit_InventoryHelperFactory_0();
            anyType = jtemp7.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            helperClass = JR_getClass(anyType);
            method = helperClass.getMethod(JR_lit("viewSummary"), null);
            result = ((JString)(method.invoke(anyType, null)));
            
            this.pageContext.getOut().print(result);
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
            error = JR_lit("Failed to View Summary");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("viewSummary()"), e);
            }
            {
                JR_Frame jtry4;
                Throwable jrethrow4 = null;
                JR_push(&jtry4);
                if (setjmp(jtry4.buf) == 0) {
                
                this.pageContext.getOut().print(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br>"))));
                
                this.pageContext.getOut().print(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Exception: ")), JR_ofObject(e))), JR_ofString(JR_lit("<br>"))));
                JR_pop(&jtry4);
                } else {
                Throwable jcaught4 = jtry4.exception;
                if (JR_isA(jcaught4, class(Exception))) {
                Exception e2 = (Exception)jcaught4;
                jtemp12 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.LICENSINGERROR)) {
                    this.logUtil.put(JR_lit("Exception in Exception Handling"), this, JR_lit("viewSummary())"), e);
                }
                }
                else jrethrow4 = jcaught4;
                }
                if (jrethrow4 != null) JR_throw(jrethrow4);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual int doStartTag()
   {
      JString jtemp13;
      JString jtemp14;
      JString jtemp15;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            if (this.getCommand() != null) {
                jtemp13 = this.getCommand();
                if (jtemp13.compareTo((GLOBALS2_jclinit(), GLOBALS2_SEARCH)) == 0) {
                    this.setName(JR_lit("Basic Search Inventory View"));
                    this.setObjectFile(JR_lit("views.generic.inventory.AutoSearchValidationInventoryView"));
                    this.search();
                    { int jreturnValue = (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_EVAL_BODY_INCLUDE); JR_pop(&jtry5); return jreturnValue; }
                } else if (jtemp14.compareTo((GLOBALS2_jclinit(), GLOBALS2_VIEWSUMMARY)) == 0) {
                    this.setName(JR_lit("Basic Inventory View"));
                    this.setObjectFile(JR_lit("views.generic.inventory.AutoValidationInventoryView"));
                    this.viewSummary();
                    { int jreturnValue = (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_EVAL_BODY_INCLUDE); JR_pop(&jtry5); return jreturnValue; }
                } else if (jtemp15.compareTo((GLOBALS2_jclinit(), GLOBALS2_VIEW)) == 0) {
                    this.setName(JR_lit("Basic Inventory View"));
                    this.setObjectFile(JR_lit("views.generic.inventory.AutoValidationInventoryView"));
                    { int jreturnValue = StoreValidationTransformTag::doStartTag(); JR_pop(&jtry5); return jreturnValue; }
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Such View Command: ")), JR_ofObject(this.getCommand()))));
                }
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Command Null")));
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught5;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_SKIP_BODY);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
};


void InventoryTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


