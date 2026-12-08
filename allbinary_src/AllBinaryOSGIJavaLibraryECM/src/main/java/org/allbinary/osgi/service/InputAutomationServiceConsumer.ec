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
import "CommonStrings"
import "OSGIServiceUtil"
import "BundleContext"
import "OSGIServiceVisitorInterface"
import "BasicArrayList"
import "OSGIServiceInterface"
import "ServiceReference"

public class InputAutomationServiceConsumer : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   OSGIServiceUtil osgiServiceUtil;
   JString registryName;
   JObject bundleContext;
   JObject osgiServiceVisitorInterface;

   void jfields_InputAutomationServiceConsumer()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.osgiServiceUtil = OSGIServiceUtil_getInstance();
   }
   InputAutomationServiceConsumer jinit_InputAutomationServiceConsumer_3(JString registryName, JObject bundleContext, JObject osgiServiceVisitorInterface)
   {
      jinit_JObject_0();
      jfields_InputAutomationServiceConsumer();
      {
        this.setRegistryName(registryName);
        this.setBundleContext(bundleContext);
        this.setOsgiServiceVisitorInterface(osgiServiceVisitorInterface);
      }
      return this;
   }
   virtual void process()
   {
      JObject jtemp1;
        BasicArrayList vector;
        int size;
        JObject osgiServiceInterface;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        vector = this.osgiServiceUtil.getServicesObjectVector(this.getBundleContext(), (void *)(this.getServiceReferences()));
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Processing ")), JR_ofInt(vector.size()))), JR_ofString(JR_lit(" Services"))), this, this.commonStrings.PROCESS);
        size = vector.size();
        osgiServiceInterface = null;
        { int index; for (index = 0; index < size; index++) {
            osgiServiceInterface = ((JObject)(vector.get_(index)));
            jtemp1 = this.getOsgiServiceVisitorInterface();
            if (!((Boolean)((void * (*)(void *, void *))JR_method(jtemp1, "visit"))(jtemp1, osgiServiceInterface))) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Unable to process service: ")), JR_ofObject(osgiServiceInterface))));
            }
        } }
   }
   JObject * getServiceReferences()
   {
      JObject jtemp2;
        jtemp2 = this.getBundleContext();
        return ((JObject *)((void * (*)(void *, void *, void *))JR_method(jtemp2, "getServiceReferences"))(jtemp2, this.getRegistryName(), null));
   }
   virtual JObject getBundleContext()
   {
        return this.bundleContext;
   }
   virtual void setBundleContext(JObject aBundleContext)
   {
        this.bundleContext = aBundleContext;
   }
   virtual JString getRegistryName()
   {
        return this.registryName;
   }
   virtual void setRegistryName(JString registryName)
   {
        this.registryName = registryName;
   }
   virtual JObject getOsgiServiceVisitorInterface()
   {
        return this.osgiServiceVisitorInterface;
   }
   virtual void setOsgiServiceVisitorInterface(JObject osgiServiceVisitorInterface)
   {
        this.osgiServiceVisitorInterface = osgiServiceVisitorInterface;
   }
};


void InputAutomationServiceConsumer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


