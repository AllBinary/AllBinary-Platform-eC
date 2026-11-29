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
// package admin.tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TableTag"
import "AdminConfigurationHelperFactory"
import "AdminConfigurationRequestHelperFactory"

public class AdminConfigurationTag : TableTag
{
public:
   AdminConfigurationTag jinit_AdminConfigurationTag_0()
   {
      jinit_TableTag_0();
      {
        this.setTagHelperFactory((AdminConfigurationHelperFactory { }).jinit_AdminConfigurationHelperFactory_0());
        this.setTagRequestHelperFactory((AdminConfigurationRequestHelperFactory { }).jinit_AdminConfigurationRequestHelperFactory_0());
      }
      return this;
   }
};


void AdminConfigurationTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


