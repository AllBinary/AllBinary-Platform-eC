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
// package org.allbinary.game.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HealthBarAnimation"
import "Rectangle"
import "BasicColorFactory"
import "AllBinaryLayer"
import "ColorBufferList"
import "Number3dBufferList"
import "Object3dProcessorUtil"
import "Object3dProcessor"
import "OpenGLESGraphics"
import "GL10"
import "ViewPositionBase"
import "Number3d"
import "Graphics"

public class HealthBarThreedAnimation : HealthBarAnimation
{
public:
   Rectangle rectangle;
   BasicColorFactory basicColorFactory;
   Object3dProcessor object3dProcessor;

   void jfields_HealthBarThreedAnimation()
   {
      Object3dProcessorUtil jtemp5;
    this.basicColorFactory = BasicColorFactory_getInstance();
    jtemp5 = Object3dProcessorUtil_getInstance();
    this.object3dProcessor = jtemp5.getInstanceObject3dProcessor();
   }
   HealthBarThreedAnimation jinit_HealthBarThreedAnimation_2(AllBinaryLayer layerInterface, int location)
   {
      {
        jinit_HealthBarAnimation_2(layerInterface, location);
        jfields_HealthBarThreedAnimation();
        this.basicColor = this.basicColorFactory.GREEN;
        this.colorP = this.basicColor.intValue();
        this.rectangle = (Rectangle { }).jinit_Rectangle_5(0, 0, 1, 1, this.basicColor);
        this.rectangle.setDoubleSidedEnabled(true);
        this.rectangle.setNormalsEnabled(false);
        this.rectangle.setTexturesEnabled(false);
      }
      return this;
   }
   void updateColor()
   {
      int jtemp2;
        ColorBufferList colorBufferList;
        int size;
        
        colorBufferList = this.rectangle.getVertices().getColor4BufferList();
        size = colorBufferList.size();
        index--; jtemp2 = index;
        { int index; for (index = size; jtemp2 >= 0; ) {
            colorBufferList.set__2(index, this.basicColor);
        } }
   }
   void updateSize()
   {
      int jtemp4;
        Number3dBufferList number3dBufferList;
        int width;
        int height;
        int segsH;
        int segsW;
        int row;
        int col;
        float w;
        float h;
        float width5;
        float height5;
        int index;
        
        number3dBufferList = this.rectangle.getVertices().getPointsOnFacesNumber3dBufferList();
        width = this.x2;
        height = this.thickness * 2;
        segsH = 1;
        segsW = 1;
        row = 0;
        col = 0;
        w = ((float) (width / segsW));
        h = ((float) (height / segsH));
        width5 = ((float) width) / 2.0f;
        height5 = ((float) height) / 2.0f;
        index = 0;
        for (row = 0; row <= segsH; row++) {
            for (col = 0; col <= segsW; col++) {
                jtemp4 = index; index++;
                number3dBufferList.set__4(jtemp4, ((float) col) * w - width5, ((float) row) * h - height5, 0.0f);
            }
        }
   }
   virtual void onHealthChange(int newX2)
   {
        HealthBarAnimation::onHealthChange(newX2);
        this.updateColor();
        this.updateSize();
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
        OpenGLESGraphics openGLESGraphics;
        JObject gl;
        ViewPositionBase viewPosition;
        Number3d positionNumber3d;
        openGLESGraphics = ((OpenGLESGraphics)(graphics));
        gl = openGLESGraphics.getGl10();
        viewPosition = this.allbinaryLayer.getViewPosition();
        positionNumber3d = this.rectangle.getPosition();
        positionNumber3d.x = -(((float) viewPosition.getX()));
        positionNumber3d.z = -(((float) viewPosition.getY()));
        positionNumber3d.y = ((float) (viewPosition.getZ() + this.allbinaryLayer.getHeight()));
        this.object3dProcessor.drawObject(gl, this.rectangle);
   }
};


void HealthBarThreedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


