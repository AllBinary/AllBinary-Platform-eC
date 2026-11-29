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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TestClientInformation"
import "AbeClientInformationInterface"

public class ServiceClientInformationInterfaceFactory : JObject
{
public:

   ServiceClientInformationInterfaceFactory jinit_ServiceClientInformationInterfaceFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

TestClientInformation ServiceClientInformationInterfaceFactory_instance;

void ServiceClientInformationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ServiceClientInformationInterfaceFactory_instance = (TestClientInformation { }).jinit_TestClientInformation_0();
}

JObject ServiceClientInformationInterfaceFactory_getInstance()
{
        return (ServiceClientInformationInterfaceFactory_jclinit(), ServiceClientInformationInterfaceFactory_instance);
}


