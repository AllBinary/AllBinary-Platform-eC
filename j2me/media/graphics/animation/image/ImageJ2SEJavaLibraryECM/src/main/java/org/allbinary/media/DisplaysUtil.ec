/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Toolkit"
import "Dimension"
import "Rectangle"
import "PointFactory"
import "GraphicsEnvironment"
import "GraphicsDevice"
import "DisplayMode"

public class DisplaysUtil : JObject
{
public:

   DisplaysUtil jinit_DisplaysUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Rectangle getPrimaryScreenSize()
   {
      PointFactory jtemp2;
        Dimension dimension;
        
        dimension = Toolkit_getDefaultToolkit().getScreenSize();
        jtemp2 = PointFactory_getInstance();
        return (Rectangle { }).jinit_Rectangle_3(jtemp2.ZERO_ZERO, dimension.width, dimension.height);
   }
   virtual Rectangle * getScreenSizesAsRectangleArray()
   {
      PointFactory jtemp3;
        GraphicsEnvironment graphicsEnvironment;
        GraphicsDevice * graphicsDeviceArray;
        GraphicsDevice graphicsDevice;
        DisplayMode displayMode;
        Rectangle rectangle;
        int size;
        Rectangle * rectangleArray;
        graphicsEnvironment = GraphicsEnvironment_getLocalGraphicsEnvironment();
        graphicsDeviceArray = graphicsEnvironment.getScreenDevices();
        graphicsDevice = null;
        displayMode = null;
        rectangle = null;
        size = JR_len(graphicsDeviceArray);
        rectangleArray = ((Rectangle *) JR_newArray(sizeof(Rectangle), size));
        { int index; for (index = 0; index < size; index++) {
            graphicsDevice = graphicsDeviceArray[index];
            displayMode = graphicsDevice.getDisplayMode();
            jtemp3 = PointFactory_getInstance();
            rectangle = (Rectangle { }).jinit_Rectangle_3(jtemp3.ZERO_ZERO, displayMode.getWidth(), displayMode.getHeight());
            rectangleArray[index] = rectangle;
        } }
        return rectangleArray;
   }
};

DisplaysUtil DisplaysUtil_instance;

void DisplaysUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DisplaysUtil_instance = (DisplaysUtil { }).jinit_DisplaysUtil_0();
}

DisplaysUtil DisplaysUtil_getInstance()
{
        return (DisplaysUtil_jclinit(), DisplaysUtil_instance);
}


