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
// package org.allbinary.game.ag.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class MineVectorData : JObject
{
public:
   MineVectorData jinit_MineVectorData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int * * * MineVectorData_points;

void MineVectorData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MineVectorData_points = ((int * * *) JR_arrayOfRef(1, ((int * *) JR_arrayOfRef(18, ((int *) JR_arrayOfInt(sizeof(int), 2, 10, 5)), ((int *) JR_arrayOfInt(sizeof(int), 2, 2, 6)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000)), ((int *) JR_arrayOfInt(sizeof(int), 2, 2, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 10, 9)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000)), ((int *) JR_arrayOfInt(sizeof(int), 2, 10, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 2, 9)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000)), ((int *) JR_arrayOfInt(sizeof(int), 2, 2, 5)), ((int *) JR_arrayOfInt(sizeof(int), 2, 10, 6)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000)), ((int *) JR_arrayOfInt(sizeof(int), 2, 7, 9)), ((int *) JR_arrayOfInt(sizeof(int), 2, 5, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000)), ((int *) JR_arrayOfInt(sizeof(int), 2, 7, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 5, 9)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000))))));
}


