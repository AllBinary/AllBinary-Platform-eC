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
// package org.allbinary.input.media.image.capture
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "Toolkit"
import "Dimension"
import "Rectangle"
import "InputRobotFactory"
import "ABHashtable"
import "BufferedImage"
import "InputRobotInterface"

public class ScreenScavangerRobot : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_ScreenScavangerRobot()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ScreenScavangerRobot jinit_ScreenScavangerRobot_0()
   {
      jinit_JObject_0();
      jfields_ScreenScavangerRobot();
      {
      }
      return this;
   }
   virtual BufferedImage * getScreenAsBufferedImages()
   {
      InputRobotFactory jtemp2;
        Dimension dimScreenSize;
        Rectangle rectScreenSize;
        ABHashtable robotHashtable;
        BufferedImage * bufferedImageArray;
        int index;
        JObject inputRobotInterface;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getScreenAsBufferedImages"));
        
        dimScreenSize = Toolkit_getDefaultToolkit().getScreenSize();
        rectScreenSize = (Rectangle { }).jinit_Rectangle_1(dimScreenSize);
        jtemp2 = InputRobotFactory_getInstance();
        robotHashtable = jtemp2.get__0();
        bufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), 1));
        index = 0;
        inputRobotInterface = ((JObject)(robotHashtable.get_(JR_lit("Java Robot"))));
        bufferedImageArray[index] = ((BufferedImage)((void * (*)(void *, void *))JR_method(inputRobotInterface, "createScreenCapture"))(inputRobotInterface, rectScreenSize));
        this.logUtil.putF(JR_lit("Finish"), this, JR_lit("getScreenAsBufferedImages"));
        return bufferedImageArray;
   }
};


void ScreenScavangerRobot_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


