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
import "TagHelperFactoryInterface"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "HelperFactory"
import "HashMap"
import "PageContext"
import "LicensingException"

public class CustomLoaderHelperFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }
   CustomLoaderHelperFactory jinit_CustomLoaderHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance2(HashMap hashMap, PageContext pageContext)
   {
        JObject abeClientInformation;
        abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
        return HelperFactory_getInstance5(abeClientInformation, (CustomLoaderHelperFactory_jclinit(), CustomLoaderHelperFactory_FACTORYNAME), (CustomLoaderHelperFactory_jclinit(), CustomLoaderHelperFactory_CLASSNAME), hashMap, pageContext);
   }
   virtual JObject getInstance1(JObject abeClientInformation)
   {
        return HelperFactory_getInstance3(abeClientInformation, (CustomLoaderHelperFactory_jclinit(), CustomLoaderHelperFactory_FACTORYNAME), (CustomLoaderHelperFactory_jclinit(), CustomLoaderHelperFactory_CLASSNAME));
   }
};

JString CustomLoaderHelperFactory_CLASSNAME;
JString CustomLoaderHelperFactory_FACTORYNAME;

void CustomLoaderHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CustomLoaderHelperFactory_CLASSNAME = JR_lit("admin.taghelpers.CustomLoaderHelper");
   
   CustomLoaderHelperFactory_FACTORYNAME = JR_lit("CustomLoaderHelperFactory");
}


