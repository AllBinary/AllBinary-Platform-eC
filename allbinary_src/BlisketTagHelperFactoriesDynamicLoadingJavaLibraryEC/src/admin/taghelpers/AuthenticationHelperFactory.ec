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
import "HelperFactory"
import "HashMap"
import "PageContext"
import "LicensingException"
import "HttpServletRequest"

public class AuthenticationHelperFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }
   AuthenticationHelperFactory jinit_AuthenticationHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance(HashMap hashMap, PageContext pageContext)
   {
        return HelperFactory_getInstance4((AuthenticationHelperFactory_jclinit(), AuthenticationHelperFactory_FACTORYNAME), (AuthenticationHelperFactory_jclinit(), AuthenticationHelperFactory_CLASSNAME), hashMap, pageContext);
   }
   virtual JObject getInstance_2_HashMapHttpServletRequest(HashMap hashMap, HttpServletRequest httpServletRequest)
   {
        return HelperFactory_getInstance4((AuthenticationHelperFactory_jclinit(), AuthenticationHelperFactory_FACTORYNAME), (AuthenticationHelperFactory_jclinit(), AuthenticationHelperFactory_CLASSNAME), hashMap, httpServletRequest);
   }
};

JString AuthenticationHelperFactory_CLASSNAME;
JString AuthenticationHelperFactory_FACTORYNAME;

void AuthenticationHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AuthenticationHelperFactory_CLASSNAME = JR_lit("admin.taghelpers.AuthenticationHelper");
   
   AuthenticationHelperFactory_FACTORYNAME = JR_lit("AuthenticationHelperFactory");
}


