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
// package org.allbinary.game.graphics.hud
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UpdateMyFontInterface"
import "LogUtil"
import "CommonStrings"
import "CanvasStrings"
import "BasicColorSetUtil"
import "DisplayInfoSingleton"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "HudGraphicsPosition"
import "BasicColorFactory"
import "BasicColor"
import "Graphics"
import "BasicHudFactory"
import "Anchor"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "DisplayChangeEvent"
import "PointFactory"
import "GPoint"
import "J2MEUtil"

public class BasicHud : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CanvasStrings canvasStrings;
   BasicColorSetUtil basicSetColorUtil;
   DisplayInfoSingleton displayInfo;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   int location;
   int direction;
   int bufferZone;
   int bufferZoneY;
   HudGraphicsPosition hudGraphicsPosition;
   int x;
   int y;
   BasicColor basicColor;
   int color;
   int updateMaxWidth;
   int updateMaxHeight;
   int offsetY;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicHud()
   {
      BasicColorFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.canvasStrings = CanvasStrings_getInstance();
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    this.displayInfo = DisplayInfoSingleton_getInstance();
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.hudGraphicsPosition = (HudGraphicsPosition_jclinit(), HudGraphicsPosition_NULL_HUD_GRAPHICS_POSITION);
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.BLACK;
   }
   BasicHud jinit_BasicHud_4(int location, int direction, int bufferZone, BasicColor basicColor)
   {
      DisplayInfoSingleton jtemp2;
      jinit_JObject_0();
      jfields_BasicHud();
      {
        this.setLocation(location);
        this.setDirection(direction);
        this.setBufferZone(bufferZone);
        jtemp2 = DisplayInfoSingleton_getInstance();
        this.onDisplayChangeEvent(jtemp2.displayChangeEvent);
        this.setBasicColorP(basicColor);
        this.color = basicColor.intValue();
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      GPoint jtemp3;
      GPoint jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.hudGraphicsPosition = this.getHudGraphicsPositionWH(this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight(), this.updateMaxWidth, this.updateMaxHeight);
            jtemp3 = this.hudGraphicsPosition.getPoint();
            this.x = jtemp3.getX();
            jtemp4 = this.hudGraphicsPosition.getPoint();
            this.setY(jtemp4.getY());
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual int getLocation()
   {
        return this.location;
   }
   virtual int getDirection()
   {
        return this.direction;
   }
   virtual HudGraphicsPosition getHudGraphicsPositionWH(int width, int height, int maxWidth, int maxHeight)
   {
        int x;
        int y;
        int anchor;
        BasicHudFactory basicHudFactory;
        x = 0;
        y = 0;
        anchor = 0;
        basicHudFactory = BasicHudFactory_getInstance();
        if (basicHudFactory.BOTTOMLEFT == this.getLocation()) {
            x = this.bufferZone + 2;
            y = height - maxHeight - this.bufferZone;
            anchor = (Graphics_jclinit(), Graphics_BOTTOM) & (Graphics_jclinit(), Graphics_LEFT);
        } else if (basicHudFactory.BOTTOMRIGHT == this.getLocation()) {
            x = width - maxWidth;
            y = height - maxHeight - this.bufferZone;
            anchor = (Graphics_jclinit(), Graphics_BOTTOM) & (Graphics_jclinit(), Graphics_RIGHT);
        } else if (basicHudFactory.TOPLEFT == this.getLocation()) {
            x = this.bufferZone + 2;
            y = this.bufferZoneY;
            anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
        } else if (basicHudFactory.TOPRIGHT == this.getLocation()) {
            x = width - maxWidth;
            y = this.bufferZoneY;
            anchor = (Graphics_jclinit(), Graphics_TOP) & (Graphics_jclinit(), Graphics_RIGHT);
        } else if (basicHudFactory.TOPCENTER == this.getLocation()) {
            x = ((width - maxWidth) / 2);
            y = this.bufferZoneY;
            anchor = (Graphics_jclinit(), Graphics_TOP) & (Graphics_jclinit(), Graphics_HCENTER);
        } else if (basicHudFactory.BOTTOMCENTER == this.getLocation()) {
            x = ((width - maxWidth) / 2);
            y = height - maxHeight - this.bufferZone;
            anchor = (Graphics_jclinit(), Graphics_BOTTOM) & (Graphics_jclinit(), Graphics_HCENTER);
        } else if (basicHudFactory.ABSOLUTE == this.getLocation()) {
            x = maxHeight;
            y = maxWidth;
            anchor = 0;
        }
        return (HudGraphicsPosition { }).jinit_HudGraphicsPosition_2(this.getPoint(x, y), anchor);
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp5;
        jtemp5 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp5.PERFORMANCE_MESSAGE, this);
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual GPoint getPoint(int x, int y)
   {
      PointFactory jtemp6;
        jtemp6 = PointFactory_getInstance();
        return jtemp6.createXY(x, y);
   }
   virtual int getBufferZone()
   {
        return this.bufferZone;
   }
   virtual void setBufferZone(int bufferZone)
   {
        this.bufferZone = bufferZone;
        if (J2MEUtil_isHTML()) {
            this.bufferZoneY = this.bufferZone;
        } else {
            this.bufferZoneY = this.bufferZone + 5;
        }
   }
   virtual void setLocation(int location)
   {
        this.location = location;
   }
   virtual void setDirection(int direction)
   {
        this.direction = direction;
   }
   virtual HudGraphicsPosition getHudGraphicsPosition()
   {
        return this.hudGraphicsPosition;
   }
   virtual int getColor()
   {
        return this.color;
   }
   virtual int getX()
   {
        return this.x;
   }
   virtual void setX(int x)
   {
        this.x = x;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual void setY(int y)
   {
        this.y = y;
   }
   virtual int getY()
   {
        return this.y;
   }
   virtual void paintSSO(Graphics graphics, JString string, JString string2, int offset)
   {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        graphics.drawString_4_Stringintintint(string, this.x, this.getY(), this.hudGraphicsPosition.getAnchor());
        graphics.drawString_4_Stringintintint(string2, this.x + offset, this.getY(), this.hudGraphicsPosition.getAnchor());
   }
   virtual void paintSSOO(Graphics graphics, JString string, JString string2, int offset, int offset2)
   {
        this.myFontProcessor.process(graphics);
        graphics.setColor_1_int(this.getColor());
        graphics.drawString_4_Stringintintint(string, this.x + offset, this.getY(), this.hudGraphicsPosition.getAnchor());
        graphics.drawString_4_Stringintintint(string2, this.x + offset2, this.getY(), this.hudGraphicsPosition.getAnchor());
   }
   virtual void paintDXY(Graphics graphics, uint16 * charArray, int offset, int len, uint16 * charArray2, int offset2, int len2, int xOffset, int xOffset2)
   {
        int y;
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        y = this.getY();
        graphics.drawChars_6_charAintintintintint((void *)(charArray), offset, len, this.x + xOffset, y, this.hudGraphicsPosition.getAnchor());
        graphics.drawChars_6_charAintintintintint((void *)(charArray2), offset2, len2, this.x + xOffset2, y, this.hudGraphicsPosition.getAnchor());
   }
   virtual void paintDX(Graphics graphics, uint16 * charArray, int offset, int len, uint16 * charArray2, int offset2, int len2, int xOffset)
   {
        int y;
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        y = this.getY();
        graphics.drawChars_6_charAintintintintint((void *)(charArray), offset, len, this.x, y, this.hudGraphicsPosition.getAnchor());
        graphics.drawChars_6_charAintintintintint((void *)(charArray2), offset2, len2, this.x + xOffset, y, this.hudGraphicsPosition.getAnchor());
   }
   virtual void paintOffsetAndLength(Graphics graphics, uint16 * charArray, int offset, int len)
   {
        int y;
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        y = this.getY();
        graphics.drawChars_6_charAintintintintint((void *)(charArray), offset, len, this.x, y, this.hudGraphicsPosition.getAnchor());
   }
   virtual void paintString(Graphics graphics, JString string)
   {
        int y;
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        y = this.getY() + this.offsetY;
        graphics.drawString_4_Stringintintint(string, this.x, y, this.hudGraphicsPosition.getAnchor());
   }
};


void BasicHud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


