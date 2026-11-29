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
// package org.allbinary.logic.system.loader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NativeLibraryHelperWrapper"
import "SecuredNativeLibraryInterface"
import "AbKeys"
import "AbeClientInformationInterface"
import "LicensingException"

public class SecuredNativeLibraryHelperWrapper : NativeLibraryHelperWrapper
{
public:
   JObject securedNativeLibraryInterface;
   SecuredNativeLibraryHelperWrapper jinit_SecuredNativeLibraryHelperWrapper_1(JObject securedNativeLibraryInterface)
   {
      {
        jinit_NativeLibraryHelperWrapper_1(((JString)((void * (*)(void *))JR_method(securedNativeLibraryInterface, "getLibraryName"))(securedNativeLibraryInterface)));
        this.securedNativeLibraryInterface = securedNativeLibraryInterface;
      }
      return this;
   }
   virtual bool unlock(JObject abeClientInformation)
   {
      AbKeys jtemp1;
        jtemp1 = AbKeys_getInstance();
        return ((bool (*)(void *, void *))JR_method(this.securedNativeLibraryInterface, "unlock"))(this.securedNativeLibraryInterface, jtemp1.getKey(abeClientInformation, ((JString)((void * (*)(void *))JR_method(this.securedNativeLibraryInterface, "getName"))(this.securedNativeLibraryInterface))));
   }
};


void SecuredNativeLibraryHelperWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


