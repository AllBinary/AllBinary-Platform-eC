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
import "LogUtil"
import "AbeFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "LicensingException"
import "AbeClientInformationInterface"
import "HashMap"
import "HttpServletRequest"
import "CommonStrings"
import "PageContext"

public class HelperFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_HelperFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   HelperFactory jinit_HelperFactory_0()
   {
      jinit_JObject_0();
      jfields_HelperFactory();
      {
      }
      return this;
   }
};


void HelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject HelperFactory_getInstance_5_AbeClientInformationInterfaceStringStringHashMapHttpServletRequest(JObject abeClientInformation, JString factoryName, JString className, HashMap hashMap, HttpServletRequest httpServletRequest)
{
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject * params;
            JClass * classes;
            AbeFactory abeFactory;
            JObject anyType;
            params = ((JObject *) JR_newArray(sizeof(JObject), 2));
            classes = ((JClass *) JR_newArray(sizeof(JClass), 2));
            abeFactory = AbeFactory_getInstance();
            classes[0] = JR_getClass(hashMap);
            classes[1] = abeFactory.getClass(abeClientInformation, JR_lit("javax.servlet.http.HttpServletRequest"));
            params[0] = ((JObject)(hashMap));
            params[1] = ((JObject)(httpServletRequest));
            anyType = abeFactory.getInstance4(abeClientInformation, className, (void *)(classes), (void *)(params));
            { JObject jreturnValue = anyType; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JString error;
            error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed To Get Instance Args: HashMap=")), JR_ofString(hashMap.toString()))), JR_ofString(JR_lit(" HttpServletRequest=")))), JR_ofObject(httpServletRequest));
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.TAGHELPERFACTORYERROR)) {
                logUtil.put(error, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed To Get Instance");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERFACTORYERROR)) {
                logUtil.put(error, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

JObject HelperFactory_getInstance_5_AbeClientInformationInterfaceStringStringHashMapPageContext(JObject abeClientInformation, JString factoryName, JString className, HashMap hashMap, PageContext pageContext)
{
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject * params;
            JClass * classes;
            AbeFactory abeFactory;
            JObject anyType;
            params = ((JObject *) JR_newArray(sizeof(JObject), 2));
            classes = ((JClass *) JR_newArray(sizeof(JClass), 2));
            abeFactory = AbeFactory_getInstance();
            classes[0] = JR_getClass(hashMap);
            classes[1] = abeFactory.getClass(abeClientInformation, JR_lit("javax.servlet.jsp.PageContext"));
            params[0] = ((JObject)(hashMap));
            params[1] = ((JObject)(pageContext));
            anyType = abeFactory.getInstance4(abeClientInformation, className, (void *)(classes), (void *)(params));
            { JObject jreturnValue = anyType; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPERFACTORYERROR)) {
                JString error;
                error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed To Get Instance Args: HashMap=")), JR_ofString(hashMap.toString()))), JR_ofString(JR_lit(" PageContext=")))), JR_ofObject(pageContext));
                logUtil.put(error, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}

JObject HelperFactory_getInstance6(JObject abeClientInformation, JString factoryName, JString className, HashMap hashMap, HashMap specialhashMap, PageContext pageContext)
{
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject * params;
            JClass * classes;
            AbeFactory abeFactory;
            JObject anyType;
            params = ((JObject *) JR_newArray(sizeof(JObject), 3));
            classes = ((JClass *) JR_newArray(sizeof(JClass), 3));
            abeFactory = AbeFactory_getInstance();
            classes[0] = JR_getClass(hashMap);
            classes[1] = JR_getClass(specialhashMap);
            classes[2] = abeFactory.getClass(abeClientInformation, JR_lit("javax.servlet.jsp.PageContext"));
            params[0] = ((JObject)(hashMap));
            params[1] = ((JObject)(specialhashMap));
            params[2] = ((JObject)(pageContext));
            anyType = abeFactory.getInstance4(abeClientInformation, className, (void *)(classes), (void *)(params));
            { JObject jreturnValue = anyType; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.TAGHELPERFACTORYERROR)) {
                JString error;
                error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed To Get Instance Args: HashMap=")), JR_ofString(hashMap.toString()))), JR_ofString(JR_lit(" PageContext=")))), JR_ofObject(pageContext));
                logUtil.put(error, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
}

JObject HelperFactory_getInstance3(JObject abeClientInformation, JString factoryName, JString className)
{
      AbeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject anyType;
            jtemp7 = AbeFactory_getInstance();
            anyType = jtemp7.getInstance2(abeClientInformation, className);
            { JObject jreturnValue = anyType; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught4;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR_concat(JR_ofString(factoryName), JR_ofString(JR_lit("->HelperFactory"))), JR_lit("getInstance(String, String, HashMap, PageContext)"), e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
}


