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
// package org.allbinary.osgi.service
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "ServiceReference"
import "OSGIServiceInterface"
import "BundleContext"

public class OSGIServiceUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_OSGIServiceUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OSGIServiceUtil jinit_OSGIServiceUtil_0()
   {
      jinit_JObject_0();
      jfields_OSGIServiceUtil();
      {
      }
      return this;
   }
   virtual BasicArrayList getServicesObjectVector(JObject bundleContext, JObject * serviceReferences)
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        if (serviceReferences != null) {
            int size;
            size = JR_len(serviceReferences);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Service References: ")), JR_ofInt(size)), this, JR_lit("getServicesObjectVector"));
            { int index; for (index = 0; index < size; index++) {
                JObject serviceReference;
                serviceReference = serviceReferences[index];
                if (serviceReference != null) {
                    JObject osgiServiceInterface;
                    osgiServiceInterface = ((JObject)(((JObject)((void * (*)(void *, void *))JR_method(bundleContext, "getService"))(bundleContext, serviceReference))));
                    if (osgiServiceInterface == null) {
                        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Service For Reference")));
                    }
                    vector.add(osgiServiceInterface);
                }
            } }
        }
        return vector;
   }
};

OSGIServiceUtil OSGIServiceUtil_instance;

void OSGIServiceUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OSGIServiceUtil_instance = (OSGIServiceUtil { }).jinit_OSGIServiceUtil_0();
}

OSGIServiceUtil OSGIServiceUtil_getInstance()
{
        return (OSGIServiceUtil_jclinit(), OSGIServiceUtil_instance);
}


