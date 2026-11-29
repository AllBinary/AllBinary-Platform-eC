/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2019 AllBinary 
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
// package org.allbinary.android
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "ResourceUtil"
import "Context"
import "ActivityManager"
import "List"
import "RunningServiceInfo"
import "ComponentName"

public class AndroidServicesUtil : JObject
{
public:
   LogUtil logUtil;
   ResourceUtil resourceUtil;
   int SERVICE_LIMIT_MAX;
   JString IS_SERVICE_RUNNING;
   JString SERVICE_NOT_FOUND_RUNNING;

   void jfields_AndroidServicesUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.resourceUtil = ResourceUtil_getInstance();
    this.SERVICE_LIMIT_MAX = 1000;
    this.IS_SERVICE_RUNNING = JR_lit("isServiceRunning");
    this.SERVICE_NOT_FOUND_RUNNING = JR_lit("Service not found Running: ");
   }

   AndroidServicesUtil jinit_AndroidServicesUtil_0()
   {
      jinit_JObject_0();
      jfields_AndroidServicesUtil();
      return this;
   }
   virtual bool isServiceRunning(JString name)
   {
        ActivityManager activityManager;
        List runningServicesList;
        RunningServiceInfo runningServiceInfo;
        ComponentName serviceComponent;
        JString serviceName;
        int size;
        
        activityManager = ((ActivityManager)(this.resourceUtil.getContext().getSystemService(Context_ACTIVITY_SERVICE)));
        runningServicesList = activityManager.getRunningServices(this.SERVICE_LIMIT_MAX);
        runningServiceInfo = null;
        serviceComponent = null;
        serviceName = null;
        size = runningServicesList.size();
        { int index; for (index = 0; index < size; index++) {
            runningServiceInfo = runningServicesList.get_(index);
            serviceComponent = runningServiceInfo.service;
            serviceName = serviceComponent.toString();
            if (serviceName.indexOf_1(name) >= 0) {
                return true;
            }
        } }
        this.logUtil.putF(JR_concat(JR_ofString(this.SERVICE_NOT_FOUND_RUNNING), JR_ofString(name)), this, this.IS_SERVICE_RUNNING);
        return false;
   }
};

AndroidServicesUtil AndroidServicesUtil_instance;

void AndroidServicesUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidServicesUtil_instance = (AndroidServicesUtil { }).jinit_AndroidServicesUtil_0();
}

AndroidServicesUtil AndroidServicesUtil_getInstance()
{
        return (AndroidServicesUtil_jclinit(), AndroidServicesUtil_instance);
}


