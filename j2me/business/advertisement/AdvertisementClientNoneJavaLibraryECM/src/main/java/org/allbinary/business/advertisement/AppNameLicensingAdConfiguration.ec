// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdConfiguration"
import "StringUtil"

public class AppNameLicensingAdConfiguration : AdConfiguration
{
public:
   AppNameLicensingAdConfiguration jinit_AppNameLicensingAdConfiguration_0()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
      {
        jtemp1 = StringUtil_getInstance();
        jtemp2 = StringUtil_getInstance();
        jtemp3 = StringUtil_getInstance();
        jinit_AdConfiguration_1((void *)(((JObject *) JR_arrayOfRef(3, jtemp1.EMPTY_STRING, jtemp2.EMPTY_STRING, jtemp3.EMPTY_STRING))));
      }
      return this;
   }
};


void AppNameLicensingAdConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


