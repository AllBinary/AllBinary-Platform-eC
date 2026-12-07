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
import "ModifyTable"
import "LogUtil"
import "WeblisketSession"
import "StoreFrontInterface"
import "QuoteRequest"
import "HttpServletRequest"
import "StoreFrontData"
import "StoreFrontFactory"
import "HashMap"
import "PageContext"
import "BasicArrayList"
import "QuoteRequestEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"

//TWB - Am I missing the correct Quote Request? Probably not
public class QuoteRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   JObject storeFrontInterface;
   QuoteRequest quoteRequest;

   void jfields_QuoteRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   QuoteRequestHelper jinit_QuoteRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      StoreFrontData jtemp1;
      jinit_ModifyTable_0();
      jfields_QuoteRequestHelper();
      {
        HttpServletRequest request;
        JString storeName;
        request = ((HttpServletRequest)(pageContext.getRequest()));
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.quoteRequest = (QuoteRequest { }).jinit_QuoteRequest_2(this.weblisketSession.getUserName(), request);
        jtemp1 = StoreFrontData_getInstance();
        storeName = ((JString)(hashMap.get_(jtemp1.NAME)));
        if (storeName != null) {
            this.storeFrontInterface = StoreFrontFactory_getInstance1(storeName);
        }
      }
      return this;
   }
   virtual Boolean isValid()
   {
        return this.quoteRequest.isValid();
   }
   virtual JString validationInfo()
   {
        return this.quoteRequest.validationInfo();
   }
   virtual JString insert()
   {
      QuoteRequestEntity jtemp2;
      QuoteRequestEntityFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList values;
            JString success;
            values = this.quoteRequest.toVector();
            jtemp3 = QuoteRequestEntityFactory_getInstance();
            jtemp2 = jtemp3.getQuoteRequestEntityInstance();
            jtemp2.insert(values);
            success = JR_lit("New QuoteRequest Successfully added to the QuoteRequest Table");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("add()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to add QuoteRequest");
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("add()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString update()
   {
      QuoteRequestEntity jtemp6;
      QuoteRequestEntityFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            HashMap values;
            JString success;
            values = this.quoteRequest.toHashMap();
            jtemp7 = QuoteRequestEntityFactory_getInstance();
            jtemp6 = jtemp7.getQuoteRequestEntityInstance();
            jtemp6.update(this.quoteRequest.getUserName(), values);
            success = JR_lit("New QuoteRequest Successfully updated");
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to update QuoteRequest");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString delete_()
   {
        return this.commonStrings.NOT_IMPLEMENTED;
   }
};


void QuoteRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


