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
// package org.allbinary.osgi
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "BundleContext"
import "ServiceRegistration"
import "ServiceReference"
import "NullServiceReferenceFactory"
import "ABHashtable"

public class OSGIActivatorUtil : JObject
{
public:
   OSGIActivatorUtil jinit_OSGIActivatorUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void OSGIActivatorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void OSGIActivatorUtil_registerAsService_3(JObject bundleContext, JObject anyType, JString serviceName)
{
      StdUtil jtemp1;
        jtemp1 = StdUtil_getInstance();
        OSGIActivatorUtil_registerAsService_4(bundleContext, anyType, serviceName, jtemp1.createHashtable());
}

void OSGIActivatorUtil_registerAsService_4(JObject bundleContext, JObject anyType, JString serviceName, ABHashtable properties)
{
      NullServiceReferenceFactory jtemp2;
        JObject serviceRegistration;
        JObject serviceReference;
        serviceRegistration = ((JObject)((void * (*)(void *, void *, void *, void *))JR_method(bundleContext, "registerService"))(bundleContext, serviceName, anyType, properties));
        serviceReference = ((JObject)((void * (*)(void *))JR_method(serviceRegistration, "getReference"))(serviceRegistration));
        serviceReference = ((JObject)((void * (*)(void *, void *))JR_method(bundleContext, "getServiceReference"))(bundleContext, serviceName));
        jtemp2 = NullServiceReferenceFactory_getInstance();
        if (serviceReference == jtemp2.NULL_SERVICE_REFERENCE) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such Service Reference")));
        }
}


