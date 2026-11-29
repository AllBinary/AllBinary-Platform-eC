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
// package org.allbinary.input.automation.module.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ColorCacheFactory"
import "AutomaticCacheInterface"
import "ColorCacheable"
import "Color"
import "BufferedImage"

public class GraphicsAnalysisUtil : JObject
{
public:
   GraphicsAnalysisUtil jinit_GraphicsAnalysisUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int GraphicsAnalysisUtil_MAX = 122;

void GraphicsAnalysisUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

double GraphicsAnalysisUtil_getNominator(BufferedImage bufferedImage, Integer min_x, Integer max_x, Integer y)
{
        { int index; for (index = max_x.intValue(); index > min_x.intValue(); index -= 1) {
            Integer colorInteger;
            JObject automaticCacheInterface;
            ColorCacheable colorCacheable;
            Color color;
            colorInteger = Integer_valueOf_1(bufferedImage.getRGB(index, y.intValue()));
            automaticCacheInterface = ColorCacheFactory_getInstance();
            colorCacheable = ((ColorCacheable)(((JObject)((void * (*)(void *, void *))JR_method(automaticCacheInterface, "get_"))(automaticCacheInterface, colorInteger))));
            color = colorCacheable.getColor();
            if (color.getRed() < GraphicsAnalysisUtil_MAX && color.getGreen() < GraphicsAnalysisUtil_MAX && color.getBlue() < GraphicsAnalysisUtil_MAX) {
            } else {
                return ((double) (index - min_x.intValue()));
            }
        } }
        return 0.0;
}


