/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TouchButtonsListBuilder"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "BasicTouchButtonsBuilder"
import "BuildingScrollTouchButtonsBuilder"
import "BasicArrayListUtil"

public class EndLevelNoBuildingSelectedTouchButtonsBuilder : TouchButtonsListBuilder
{
public:
   LogUtil logUtil;

   void jfields_EndLevelNoBuildingSelectedTouchButtonsBuilder()
   {
    this.logUtil = LogUtil_getInstance();
   }

   EndLevelNoBuildingSelectedTouchButtonsBuilder jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0()
   {
      jinit_TouchButtonsListBuilder_0();
      jfields_EndLevelNoBuildingSelectedTouchButtonsBuilder();
      return this;
   }
   virtual BasicArrayList getList()
   {
      BasicTouchButtonsBuilder jtemp1;
      BuildingScrollTouchButtonsBuilder jtemp2;
      BasicArrayListUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp1 = (BasicTouchButtonsBuilder { }).jinit_BasicTouchButtonsBuilder_0();
            list.addAllList(jtemp1.getList());
            jtemp2 = (BuildingScrollTouchButtonsBuilder { }).jinit_BuildingScrollTouchButtonsBuilder_0();
            list.addAllList(jtemp2.getList());
            this.addList(list);
            { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            jtemp3 = BasicArrayListUtil_getInstance();
            return jtemp3.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void EndLevelNoBuildingSelectedTouchButtonsBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


