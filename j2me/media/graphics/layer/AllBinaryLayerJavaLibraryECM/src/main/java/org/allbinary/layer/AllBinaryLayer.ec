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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Layer"
import "LayerInterface"
import "StringUtil"
import "RectangleFactory"
import "ViewPositionBase"
import "ViewPositionEvent"
import "StringMaker"
import "CommonSeps"
import "TsUtil"
import "GPoint"
import "Rectangle"
import "Graphics"
import "BasicGroupFactory"
import "Group"
import "OpenGLFeatureUtil"
import "PositionStrings"
import "CommonLabels"

public class AllBinaryLayer : Layer
{
public:
   ViewPositionEvent viewPositionEvent;
   int halfWidth;
   int halfHeight;
   JString name;
   ViewPositionBase viewPosition;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LayerInterface") || !strcmp(jname, "NamedInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "GroupInterfaceCompositeInterface") || !strcmp(jname, "PositionInterface") || Layer::jimplements(jname);
   }

   void jfields_AllBinaryLayer()
   {
    this.viewPositionEvent = (ViewPositionEvent { }).jinit_ViewPositionEvent_1(this);
    this.viewPosition = (ViewPositionBase_jclinit(), ViewPositionBase_NULL_VIEW_POSITION);
   }
   AllBinaryLayer jinit_AllBinaryLayer_3(JString name, Rectangle rectangle, ViewPositionBase viewPosition)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonSeps jtemp6;
      TsUtil jtemp7;
      {
        JString localName;
        GPoint point;
        jinit_Layer_2(rectangle.getWidth(), rectangle.getHeight());
        jfields_AllBinaryLayer();
        localName = null;
        jtemp7 = TsUtil_getInstance();
        jtemp6 = CommonSeps_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(name);
        jtemp3 = jtemp4.append(jtemp6.COLON);
        jtemp2 = jtemp3.append(Integer_toHexString(jtemp7.hashCode1(this)));
        localName = jtemp2.toString();
        this.name = localName;
        point = rectangle.getPoint();
        this.setPosition(point.getX(), point.getY(), point.getZ());
        this.setHalfWidth((this.getWidth() >> 1));
        this.setHalfHeight((this.getHeight() >> 1));
        this.viewPosition = viewPosition;
        this.viewPosition.setAllbinaryLayer(this);
      }
      return this;
   }
   virtual void setPosition(int x, int y, int z)
   {
        Layer::setPosition(x, y, z);
   }
   virtual void moveDXYZ(int dx, int dy, int dz)
   {
        Layer::moveDXYZ(dx, dy, dz);
   }
   virtual int getXP()
   {
        return Layer::getXP();
   }
   virtual int getYP()
   {
        return Layer::getYP();
   }
   virtual int getZP()
   {
        return Layer::getZP();
   }
   virtual int getWidth()
   {
        return Layer::getWidth();
   }
   virtual int getHeight()
   {
        return Layer::getHeight();
   }
   virtual void setVisible(bool visible)
   {
        Layer::setVisible(visible);
   }
   virtual bool isVisible()
   {
        return Layer::isVisible();
   }
   virtual void paint(Graphics graphics)
   {
        Layer::paint(graphics);
   }
   virtual void onChangeEvent(ViewPositionEvent layerManagerEvent)
   {
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual void release()
   {
   }
   virtual int getX2()
   {
        return this.getXP() + this.getWidth();
   }
   virtual int getY2()
   {
        return this.getYP() + this.getHeight();
   }
   virtual int getZ2()
   {
        return ((int) (((int64) this.getZP()) + this.getDepth()));
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setHalfWidth(int halfWidth)
   {
        this.halfWidth = halfWidth;
   }
   virtual int getHalfWidth()
   {
        return this.halfWidth;
   }
   virtual void setHalfHeight(int halfHeight)
   {
        this.halfHeight = halfHeight;
   }
   virtual int getHalfHeight()
   {
        return this.halfHeight;
   }
   virtual int getHalfDepth()
   {
        return ((int) this.getDepth()) / 2;
   }
   virtual ViewPositionBase getViewPosition()
   {
        return this.viewPosition;
   }
   virtual void setViewPosition(ViewPositionBase viewPosition)
   {
        this.viewPosition = viewPosition;
   }
   virtual Group * getGroupInterface()
   {
      BasicGroupFactory jtemp8;
        jtemp8 = BasicGroupFactory_getInstance();
        return jtemp8.NONE_ARRAY;
   }
   virtual bool implmentsTickableInterface()
   {
        return false;
   }
   virtual bool implmentsGameInputInterface()
   {
        return false;
   }
   virtual bool implmentsArtificialIntelligenceCompositeInterface()
   {
        return false;
   }
   virtual bool implmentsCollidableInterface()
   {
        return false;
   }
   virtual bool implementsThreedInterface()
   {
      OpenGLFeatureUtil jtemp9;
        jtemp9 = OpenGLFeatureUtil_getInstance();
        return jtemp9.isAnyThreed();
   }
   virtual int getType()
   {
        return -1;
   }
   virtual int getMultiPlayerType()
   {
        return -1;
   }
   virtual void toStringAppend(StringMaker stringBuffer)
   {
        CommonSeps commonSeps;
        PositionStrings positionStrings;
        CommonLabels commonLabels;
        commonSeps = CommonSeps_getInstance();
        positionStrings = PositionStrings_getInstance();
        commonLabels = CommonLabels_getInstance();
        stringBuffer.append(this.getName());
        stringBuffer.append(commonSeps.COLON);
        stringBuffer.append((AllBinaryLayer_jclinit(), AllBinaryLayer_TYPE));
        stringBuffer.appendint(this.getType());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.appendint(this.getXP());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.appendint(this.getYP());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.appendint(this.getZP());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.getWidth());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.getHeight());
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        this.toStringAppend(stringBuffer);
        return stringBuffer.toString();
   }
};

AllBinaryLayer AllBinaryLayer_NULL_ALLBINARY_LAYER;
JString AllBinaryLayer_TYPE;

void AllBinaryLayer_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   AllBinaryLayer_NULL_ALLBINARY_LAYER = (AllBinaryLayer { }).jinit_AllBinaryLayer_3(jtemp1.EMPTY_STRING, (RectangleFactory_jclinit(), RectangleFactory_SINGLETON), (ViewPositionBase_jclinit(), ViewPositionBase_NULL_VIEW_POSITION));
   
   AllBinaryLayer_TYPE = JR_lit("Type: ");
}


