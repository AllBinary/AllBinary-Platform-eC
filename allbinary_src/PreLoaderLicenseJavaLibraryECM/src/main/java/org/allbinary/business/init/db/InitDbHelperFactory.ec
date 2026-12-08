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
// package org.allbinary.business.init.db
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DatabaseConnectionInfoInterface"
import "AbeFactory"
import "AbeClientInformationInterface"
import "LicensingException"

public class InitDbHelperFactory : JObject
{
public:
   InitDbHelperFactory jinit_InitDbHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString InitDbHelperFactory_CLASSNAME;

void InitDbHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InitDbHelperFactory_CLASSNAME = JR_lit("org.allbinary.business.installer.InitDbCrypted");
}

JObject InitDbHelperFactory_getInstance2(JObject abeClientInformation, JObject databaseConnectionInfoInterface)
{
      AbeFactory jtemp1;
        JObject * params;
        JClass * classes;
        JObject anyType;
        params = ((JObject *) JR_newArray(sizeof(JObject), 1));
        classes = ((JClass *) JR_newArray(sizeof(JClass), 1));
        classes[0] = JR_classOf(class(JObject));
        params[0] = ((JObject)(databaseConnectionInfoInterface));
        jtemp1 = AbeFactory_getInstance();
        anyType = jtemp1.getInstance4(abeClientInformation, (InitDbHelperFactory_jclinit(), InitDbHelperFactory_CLASSNAME), (void *)(classes), (void *)(params));
        return anyType;
}

JObject InitDbHelperFactory_getInstance1(JObject abeClientInformation)
{
      AbeFactory jtemp2;
        JObject anyType;
        jtemp2 = AbeFactory_getInstance();
        anyType = jtemp2.getInstance4(abeClientInformation, (InitDbHelperFactory_jclinit(), InitDbHelperFactory_CLASSNAME), null, null);
        return anyType;
}


