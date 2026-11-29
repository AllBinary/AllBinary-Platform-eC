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
import "HashMap"
import "BasicOptionItemsHelperFactory"
import "BasicOptionItemsRequestHelperFactory"

public class BasicOptionItemsTag : TableTag
{
public:
   HashMap propertiesHashMap;
   BasicOptionItemsTag jinit_BasicOptionItemsTag_0()
   {
      jinit_TableTag_0();
      {
        this.setTagHelperFactory((BasicOptionItemsHelperFactory { }).jinit_BasicOptionItemsHelperFactory_0());
        this.setTagRequestHelperFactory((BasicOptionItemsRequestHelperFactory { }).jinit_BasicOptionItemsRequestHelperFactory_0());
      }
      return this;
   }
};


void BasicOptionItemsTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


