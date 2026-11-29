/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.configuration.persistance
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RecordStore"

public class NullRecordStore : RecordStore
{
public:

   NullRecordStore jinit_NullRecordStore_0()
   {
      jinit_RecordStore_0();
      return this;
   }
};

NullRecordStore NullRecordStore_NULL_RECORD_STORE;

void NullRecordStore_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRecordStore_NULL_RECORD_STORE = (NullRecordStore { }).jinit_NullRecordStore_0();
}


