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
// package org.allbinary.ag.game.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class HealthVectorData : JObject
{
public:

   HealthVectorData jinit_HealthVectorData_0()
   {
      jinit_JObject_0();
      return this;
   }
};

int * * * HealthVectorData_points;

void HealthVectorData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HealthVectorData_points = ((int * * *) JR_arrayOfRef(1, ((int * *) JR_arrayOfRef(21, ((int *) JR_arrayOfInt(sizeof(int), 2, 2, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 3, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 3, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 4, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 4, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 5, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 5, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 6, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 6, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 6, 3)), ((int *) JR_arrayOfInt(sizeof(int), 2, 6, 3)), ((int *) JR_arrayOfInt(sizeof(int), 2, 3, 6)), ((int *) JR_arrayOfInt(sizeof(int), 2, 3, 6)), ((int *) JR_arrayOfInt(sizeof(int), 2, 0, 3)), ((int *) JR_arrayOfInt(sizeof(int), 2, 0, 3)), ((int *) JR_arrayOfInt(sizeof(int), 2, 0, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 0, 2)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 2, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000))))));
}


