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
import "BasicTable"
import "LogUtil"
import "WeblisketSession"
import "HttpServletRequest"
import "Portion"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "PageContext"
import "PaymentGatewayInterfaceFactory"
import "PaymentGatewayInterface"
import "PaymentGatewayEntityFactory"
import "StringMaker"
import "BasicPaymentTypeUtil"
import "AbSqlTableUtil"

public class PaymentGatewayHelper : BasicTable
{
public:
   LogUtil logUtil;
   WeblisketSession weblisketSession;
   HttpServletRequest httpServletRequest;
   Portion portion;

   void jfields_PaymentGatewayHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PaymentGatewayHelper jinit_PaymentGatewayHelper_2(HashMap hashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
      jinit_BasicTable_0();
      jfields_PaymentGatewayHelper();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
            this.httpServletRequest = ((HttpServletRequest)(pageContext.getRequest()));
            this.portion = (Portion { }).jinit_Portion_1(hashMap);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PAYMENTERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual JString insert()
   {
      PaymentGatewayInterfaceFactory jtemp2;
      PaymentGatewayEntity jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject paymentGatewayInterface;
            JString success;
            jtemp2 = (PaymentGatewayInterfaceFactory { }).jinit_PaymentGatewayInterfaceFactory_0();
            paymentGatewayInterface = jtemp2.getInstance1(this.httpServletRequest);
            ((void (*)(void *, void *))JR_method(paymentGatewayInterface, "setStoreName"))(paymentGatewayInterface, this.weblisketSession.getStoreName());
            jtemp3 = PaymentGatewayEntityFactory_getInstance();
            jtemp3.add(paymentGatewayInterface);
            success = JR_lit("Successfully Added New Payment Gateway");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert()"));
            }
            { JString jreturnValue = JR_concat(JR_ofString(success), JR_ofString(JR_lit("<br/>"))); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to add");
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("add()"), e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br>")))), JR_ofString(JR_lit("Exception: ")))), JR_ofObject(e))), JR_ofString(JR_lit("<br>")));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString update()
   {
      PaymentGatewayInterfaceFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      HashMap jtemp8;
      PaymentGatewayEntity jtemp9;
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject paymentGatewayInterface;
            JString success;
            jtemp6 = (PaymentGatewayInterfaceFactory { }).jinit_PaymentGatewayInterfaceFactory_0();
            paymentGatewayInterface = jtemp6.getInstance1(this.httpServletRequest);
            ((void (*)(void *, void *))JR_method(paymentGatewayInterface, "setStoreName"))(paymentGatewayInterface, this.weblisketSession.getStoreName());
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLTAGS)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Gateway Name: "));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(paymentGatewayInterface, "getName"))(paymentGatewayInterface)));
                stringBuffer.append(JR_lit(" HashMap="));
                jtemp8 = ((HashMap)((void * (*)(void *, bool))JR_method(paymentGatewayInterface, "toHashMap_1"))(paymentGatewayInterface, true));
                stringBuffer.append(jtemp8.toString());
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("update()"));
            }
            jtemp9 = PaymentGatewayEntityFactory_getInstance();
            jtemp9.update(paymentGatewayInterface);
            success = JR_lit("Successfully Updated Payment Gateway information");
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = JR_concat(JR_ofString(success), JR_ofString(JR_lit("<br/>"))); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to update payment gateway information");
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br/>")))), JR_ofString(JR_lit("Exception: ")))), JR_ofObject(e))), JR_ofString(JR_lit("<br/>")));
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString delete_()
   {
      PaymentGatewayInterfaceFactory jtemp12;
      PaymentGatewayEntity jtemp13;
      BasicPaymentTypeUtil jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject paymentGatewayInterface;
            JString storeName;
            JString gatewayName;
            StringMaker stringBuffer;
            JString success;
            jtemp12 = (PaymentGatewayInterfaceFactory { }).jinit_PaymentGatewayInterfaceFactory_0();
            paymentGatewayInterface = jtemp12.getInstance1(this.httpServletRequest);
            ((void (*)(void *, void *))JR_method(paymentGatewayInterface, "setStoreName"))(paymentGatewayInterface, this.weblisketSession.getStoreName());
            storeName = ((JString)((void * (*)(void *))JR_method(paymentGatewayInterface, "getStoreName"))(paymentGatewayInterface));
            gatewayName = ((JString)((void * (*)(void *))JR_method(paymentGatewayInterface, "getName"))(paymentGatewayInterface));
            jtemp14 = BasicPaymentTypeUtil_getInstance();
            jtemp13 = PaymentGatewayEntityFactory_getInstance();
            jtemp13.remove(storeName, jtemp14.get_(gatewayName));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Successfully Removed payment gateway where store name="));
            stringBuffer.append(storeName);
            stringBuffer.append(JR_lit(" and gateway name="));
            stringBuffer.append(gatewayName);
            success = stringBuffer.toString();
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("delete()"));
            }
            { JString jreturnValue = JR_concat(JR_ofString(success), JR_ofString(JR_lit("<br/>"))); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to remove payment gateway from table");
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("remove()"), e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(error), JR_ofString(JR_lit("<br/>")))), JR_ofString(JR_lit("Exception: ")))), JR_ofObject(e))), JR_ofString(JR_lit("<br>")));
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString drop()
   {
      PaymentGatewayEntity jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString success;
            jtemp17 = PaymentGatewayEntityFactory_getInstance();
            success = jtemp17.dropTable();
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGS)) {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            { JString jreturnValue = success; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to drop payment transaction result table");
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString create()
   {
      PaymentGatewayEntity jtemp20;
      LogConfigTypeFactory jtemp21;
      LogConfigTypeFactory jtemp22;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JString success;
            jtemp20 = PaymentGatewayEntityFactory_getInstance();
            success = jtemp20.createTable();
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("create()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed to create payment transaction result table");
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("create()"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JString restore()
   {
      AbSqlTableUtil jtemp23;
      LogConfigTypeFactory jtemp24;
      LogConfigTypeFactory jtemp25;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp23 = AbSqlTableUtil_getInstance();
            result = jtemp23.restoreTable(PaymentGatewayEntityFactory_getInstance(), this.portion);
            jtemp24 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("restore()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JString error;
            error = JR_lit("Failed to restore backup");
            jtemp25 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("restore()"), e);
            }
            return error;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual JString backup()
   {
      AbSqlTableUtil jtemp26;
      LogConfigTypeFactory jtemp27;
      LogConfigTypeFactory jtemp28;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp26 = AbSqlTableUtil_getInstance();
            result = jtemp26.backupTable(PaymentGatewayEntityFactory_getInstance());
            jtemp27 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("backup()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            JString error;
            error = JR_lit("Failed to make backup");
            jtemp28 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            return error;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
};


void PaymentGatewayHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


