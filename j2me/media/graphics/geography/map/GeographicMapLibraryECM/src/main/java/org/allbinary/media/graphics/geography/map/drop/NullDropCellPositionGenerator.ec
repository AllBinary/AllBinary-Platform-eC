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
// package org.allbinary.media.graphics.geography.map.drop
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseDropCellPositionGenerator"

public class NullDropCellPositionGenerator : BaseDropCellPositionGenerator
{
public:

   NullDropCellPositionGenerator jinit_NullDropCellPositionGenerator_0()
   {
      jinit_BaseDropCellPositionGenerator_0();
      return this;
   }
};

NullDropCellPositionGenerator NullDropCellPositionGenerator_instance;

void NullDropCellPositionGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullDropCellPositionGenerator_instance = (NullDropCellPositionGenerator { }).jinit_NullDropCellPositionGenerator_0();
}

NullDropCellPositionGenerator NullDropCellPositionGenerator_getInstance()
{
        return (NullDropCellPositionGenerator_jclinit(), NullDropCellPositionGenerator_instance);
}


