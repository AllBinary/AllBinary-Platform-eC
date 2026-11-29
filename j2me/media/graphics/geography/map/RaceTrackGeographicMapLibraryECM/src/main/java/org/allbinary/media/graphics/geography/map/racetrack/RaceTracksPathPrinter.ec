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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PreLogUtil"
import "StringMaker"
import "BasicArrayList"
import "CommonLabels"

public class RaceTracksPathPrinter : JObject
{
public:

   RaceTracksPathPrinter jinit_RaceTracksPathPrinter_0()
   {
      jinit_JObject_0();
      return this;
   }
   void printPath(BasicArrayList list)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        int size;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            anyType = list.get_(index);
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(JR_lit("pathList.add(cellPositionFactory.getInstance"));
            jtemp2 = jtemp3.append(anyType.toString());
            jtemp1 = jtemp2.append(JR_lit(");"));
            PreLogUtil_put(jtemp1.toString(), this, JR_lit("printPath"));
        } }
   }
   virtual void printPaths(BasicArrayList list)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      CommonLabels jtemp9;
        int size;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            jtemp8 = (StringMaker { }).jinit_StringMaker_0();
            jtemp9 = CommonLabels_getInstance();
            jtemp7 = jtemp8.append(JR_lit(" Path "));
            jtemp6 = jtemp7.appendint(index);
            jtemp5 = jtemp6.append(jtemp9.COLON_SEP);
            JR_println(JR_ofString(jtemp5.toString()));
            this.printPath(((BasicArrayList)(list.get_(index))));
        } }
   }
};


void RaceTracksPathPrinter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


