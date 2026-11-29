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
// package org.allbinary.bundle.logic.preloader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BundleActivator"
import "LogUtil"
import "BundleContext"
import "CommonStrings"
import "StdUtil"
import "ABHashtable"
import "CryptServiceFactory"
import "ServiceRegistration"
import "ServiceReference"

public class AllBinaryPreloaderActivator : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BundleActivator") || JObject::jimplements(jname);
   }

   void jfields_AllBinaryPreloaderActivator()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AllBinaryPreloaderActivator jinit_AllBinaryPreloaderActivator_0()
   {
      jinit_JObject_0();
      jfields_AllBinaryPreloaderActivator();
      {
      }
      return this;
   }
   virtual void start(JObject context)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("start"));
            AllBinaryPreloaderActivator_context = context;
            this.registerAsService();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("start"), e);
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void registerAsService()
   {
      StdUtil jtemp1;
        ABHashtable properties;
        JObject serviceRegistration;
        JObject serviceReference;
        jtemp1 = StdUtil_getInstance();
        properties = jtemp1.createHashtable();
        serviceRegistration = ((JObject)((void * (*)(void *, void *, void *, void *))JR_method(AllBinaryPreloaderActivator_context, "registerService"))(AllBinaryPreloaderActivator_context, (AllBinaryPreloaderActivator_jclinit(), AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAME), (CryptServiceFactory { }).jinit_CryptServiceFactory_0(), properties));
        serviceReference = ((JObject)((void * (*)(void *))JR_method(serviceRegistration, "getReference"))(serviceRegistration));
        serviceReference = ((JObject)((void * (*)(void *, void *))JR_method(AllBinaryPreloaderActivator_context, "getServiceReference"))(AllBinaryPreloaderActivator_context, (AllBinaryPreloaderActivator_jclinit(), AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAME)));
        if (serviceReference == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such Service Reference")));
        }
   }
   virtual void stop(JObject context)
   {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("stop"));
   }
};

JObject AllBinaryPreloaderActivator_context = null;
JString AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAME;

void AllBinaryPreloaderActivator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAME = JR_lit("bundle.abcs.logic.system.loader.CryptService");
}

JObject AllBinaryPreloaderActivator_getBundleContext()
{
        return AllBinaryPreloaderActivator_context;
}


