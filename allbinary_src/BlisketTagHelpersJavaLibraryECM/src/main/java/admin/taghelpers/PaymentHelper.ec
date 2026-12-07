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
import "Table"
import "LogUtil"
import "WeblisketSession"
import "HttpServletRequest"
import "Portion"
import "HashMap"
import "PageContext"
import "PaymentEntityFactory"
import "PaymentEntity"
import "PaymentFactory"
import "PaymentInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbSqlTableUtil"
import "LicensingException"

public class PaymentHelper : Table
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   HttpServletRequest request;
   JString value;
   Portion portion;

   void jfields_PaymentHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentHelper jinit_PaymentHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_Table_0();
      jfields_PaymentHelper();
      {
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.portion = (Portion { }).jinit_Portion_1(hashMap);
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.value = this.request.getParameter(JR_lit("VALUE"));
   }
   virtual JString insert()
   {
      PaymentEntityFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            PaymentEntity paymentEntity;
            JObject paymentInterface;
            success = JR_lit("Successfully Added Payment");
            jtemp1 = PaymentEntityFactory_getInstance();
            paymentEntity = jtemp1.getPaymentEntityInstance();
            paymentInterface = PaymentFactory_getInstance1(this.request);
            paymentEntity.add(this.weblisketSession.getUserName(), paymentInterface);
            paymentEntity.setDefault(this.weblisketSession.getUserName(), (Integer { }).jinit_Integer_1_String(paymentEntity.getLastId(this.weblisketSession.getUserName())));
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("addPayment()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to add Payment");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("addPayment()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString select()
   {
      PaymentEntityFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            PaymentEntity paymentEntity;
            success = JR_lit("Successfully Selected Payment");
            jtemp4 = PaymentEntityFactory_getInstance();
            paymentEntity = jtemp4.getPaymentEntityInstance();
            paymentEntity.setDefault(this.weblisketSession.getUserName(), (Integer { }).jinit_Integer_1_String(this.value));
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("selectPayment()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to select Payment");
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("selectPayment()"), e);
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
      PaymentEntityFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            PaymentEntity paymentEntity;
            JObject paymentInterface;
            success = JR_lit("Successfully Removed Payment");
            jtemp7 = PaymentEntityFactory_getInstance();
            paymentEntity = jtemp7.getPaymentEntityInstance();
            paymentEntity.remove(this.weblisketSession.getUserName(), (Integer { }).jinit_Integer_1_String(this.value));
            paymentInterface = paymentEntity.getDefault(this.weblisketSession.getUserName());
            if (paymentInterface == null) {
                paymentEntity.setDefault(this.weblisketSession.getUserName(), (Integer { }).jinit_Integer_1_String(paymentEntity.getLastId(this.weblisketSession.getUserName())));
            }
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("removePayment()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to remove Payment");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("removePayment()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString drop()
   {
      PaymentEntityFactory jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            PaymentEntity paymentEntity;
            JString success;
            jtemp10 = PaymentEntityFactory_getInstance();
            paymentEntity = jtemp10.getPaymentEntityInstance();
            success = paymentEntity.dropTable();
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            { JString jreturnValue = success; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to drop Admin table");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString create()
   {
      PaymentEntityFactory jtemp13;
      LogConfigTypeFactory jtemp14;
      LogConfigTypeFactory jtemp15;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            PaymentEntity paymentEntity;
            JString success;
            jtemp13 = PaymentEntityFactory_getInstance();
            paymentEntity = jtemp13.getPaymentEntityInstance();
            success = paymentEntity.createTable();
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("create()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to create user table");
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("create()"), e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString restore()
   {
      AbSqlTableUtil jtemp16;
      PaymentEntityFactory jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp17 = PaymentEntityFactory_getInstance();
            jtemp16 = AbSqlTableUtil_getInstance();
            result = jtemp16.restoreTable(jtemp17.getPaymentEntityInstance(), this.portion);
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("restore()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed to restore backup");
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("restore()"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JString backup()
   {
      AbSqlTableUtil jtemp20;
      PaymentEntityFactory jtemp21;
      LogConfigTypeFactory jtemp22;
      LogConfigTypeFactory jtemp23;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Backup Successful");
            jtemp21 = PaymentEntityFactory_getInstance();
            jtemp20 = AbSqlTableUtil_getInstance();
            result = jtemp20.backupTable(jtemp21.getPaymentEntityInstance());
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("backup()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JString error;
            error = JR_lit("Failed to make backup");
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            return error;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual JString update()
   {
        return this.commonStrings.NOT_IMPLEMENTED;
   }
};


void PaymentHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


