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
// package org.allbinary.input.motion.gesture
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "J2SEMath"
import "PointFactory"
import "GPoint"
import "Line"
import "BasicMotionGesturesHandler"
import "BasicEventHandler"
import "MotionEventCircularPool"
import "MovedMotionGesturesHandler"
import "ScrolledMotionGesturesHandler"
import "CommonStrings"
import "TouchMotionGestureFactory"
import "MotionGestureEvent"
import "MotionGestureConfigurationFactory"
import "MotionGestureConfiguration"
import "MotionGestureInput"

public class MotionGestureRecognizer : JObject
{
public:
   LogUtil logUtil;
   J2SEMath j2seMath;
   GPoint origin;
   GPoint previous;
   GPoint intermediate;
   Line line;
   BasicMotionGesturesHandler motionGesturesHandler;
   BasicEventHandler movedMotionGesturesHandler;
   BasicEventHandler scrolledMotionGesturesHandler;
   MotionEventCircularPool motionEventCircularPool;

   void jfields_MotionGestureRecognizer()
   {
      PointFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.j2seMath = J2SEMath_getInstance();
    jtemp1 = PointFactory_getInstance();
    this.origin = jtemp1.ZERO_ZERO;
    this.previous = this.origin;
    this.intermediate = this.origin;
    this.line = (Line { }).jinit_Line_2(this.origin, this.origin);
   }
   MotionGestureRecognizer jinit_MotionGestureRecognizer_1(int id)
   {
      jinit_JObject_0();
      jfields_MotionGestureRecognizer();
      {
        BasicEventHandler motionGesturesHandler;
        BasicEventHandler movedMotionGesturesHandler;
        BasicEventHandler scrolledMotionGesturesHandler;
        this.motionEventCircularPool = MotionEventCircularPool_createPool(id);
        motionGesturesHandler = (BasicEventHandler { }).jinit_BasicEventHandler_0();
        movedMotionGesturesHandler = motionGesturesHandler;
        scrolledMotionGesturesHandler = motionGesturesHandler;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            motionGesturesHandler = BasicMotionGesturesHandler_getInstance();
            movedMotionGesturesHandler = MovedMotionGesturesHandler_getInstance();
            scrolledMotionGesturesHandler = ScrolledMotionGesturesHandler_getInstance();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        this.motionGesturesHandler = ((BasicMotionGesturesHandler)(motionGesturesHandler));
        this.movedMotionGesturesHandler = movedMotionGesturesHandler;
        this.scrolledMotionGesturesHandler = scrolledMotionGesturesHandler;
      }
      return this;
   }
   virtual bool processPressedMotionEvent(GPoint current, int deviceId, int button)
   {
      TouchMotionGestureFactory jtemp2;
        MotionGestureEvent event;
        this.intermediate = this.origin;
        this.previous = this.origin;
        jtemp2 = TouchMotionGestureFactory_getInstance();
        event = this.motionEventCircularPool.getInstance1(jtemp2.PRESSED);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.motionGesturesHandler.fireEvent(event);
        return true;
   }
   virtual bool processReleasedMotionEvent(GPoint current, int deviceId, int button)
   {
      TouchMotionGestureFactory jtemp3;
        MotionGestureEvent event;
        jtemp3 = TouchMotionGestureFactory_getInstance();
        event = this.motionEventCircularPool.getInstance1(jtemp3.RELEASED);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.motionGesturesHandler.fireEvent(event);
        return true;
   }
   virtual void processDraggedMotionEvent(GPoint current, int deviceId, int buttonMask)
   {
      MotionGestureConfiguration jtemp4;
        int minimumMotionGesture;
        double gradient;
        double absGradient;
        MotionGestureConfiguration conf;
        TouchMotionGestureFactory touchMotionGestureFactory;
        MotionGestureInput newMotionGesture;
        double diagonalToleranceHigher;
        double diagonalToleranceLower;
        MotionGestureEvent event;
        if (this.previous == this.origin || this.intermediate == this.origin) {
            this.previous = current;
            this.intermediate = current;
            return;
        }
        this.line.setP1(this.previous);
        this.line.setP2(current);
        jtemp4 = MotionGestureConfigurationFactory_getInstance();
        minimumMotionGesture = jtemp4.getMinimumMotionGesture();
        if (this.j2seMath.abs(((float) this.line.getDeltaX())) < minimumMotionGesture && this.j2seMath.abs(((float) this.line.getDeltaY())) < minimumMotionGesture) {
            this.intermediate = current;
            return;
        }
        gradient = this.line.getGradient();
        absGradient = ((double) this.j2seMath.abs(((float) gradient)));
        conf = MotionGestureConfigurationFactory_getInstance();
        touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
        newMotionGesture = touchMotionGestureFactory.NO_MOTION;
        diagonalToleranceHigher = 12.0;
        diagonalToleranceLower = 12.0;
        if (conf.isDiagonalMotionGestureAllowed()) {
            diagonalToleranceHigher = ((double) (90 - conf.getDiagonalTolerance()));
            diagonalToleranceLower = ((double) conf.getDiagonalTolerance());
        }
        if (absGradient > tan(((diagonalToleranceHigher) * 3.14159265358979323846 / 180.0))) {
            if (this.line.getDeltaY() > 0.0) {
                newMotionGesture = touchMotionGestureFactory.UP;
            } else {
                newMotionGesture = touchMotionGestureFactory.DOWN;
            }
        } else {
            if (absGradient < tan(((diagonalToleranceLower) * 3.14159265358979323846 / 180.0))) {
                if (this.line.getDeltaX() > 0.0) {
                    newMotionGesture = touchMotionGestureFactory.LEFT;
                } else {
                    newMotionGesture = touchMotionGestureFactory.RIGHT;
                }
            } else {
                if (gradient > 0.0) {
                    if (this.line.getDeltaX() > 0.0) {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_LEFT;
                    } else {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT;
                    }
                } else {
                    if (this.line.getDeltaX() > 0.0) {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_LEFT;
                    } else {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_RIGHT;
                    }
                }
            }
        }
        this.previous = current;
        this.intermediate = current;
        event = this.motionEventCircularPool.getInstance1(newMotionGesture);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.motionGesturesHandler.fireEvent(event);
        return;
   }
   virtual bool processMovedMotionEvent(GPoint current, int deviceId, int button)
   {
      TouchMotionGestureFactory jtemp5;
        MotionGestureEvent event;
        jtemp5 = TouchMotionGestureFactory_getInstance();
        event = this.motionEventCircularPool.getInstance1(jtemp5.NO_MOTION);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.movedMotionGesturesHandler.fireEvent(event);
        return true;
   }
   virtual bool processScrolledMotionEvent(GPoint current, int deviceId, int button)
   {
        TouchMotionGestureFactory touchMotionGestureFactory;
        MotionGestureInput newMotionGesture;
        MotionGestureEvent event;
        touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
        newMotionGesture = touchMotionGestureFactory.NO_MOTION;
        if (button > 0) {
            newMotionGesture = touchMotionGestureFactory.SCROLL_UP;
        } else if (button < 0) {
            newMotionGesture = touchMotionGestureFactory.SCROLL_DOWN;
        }
        event = this.motionEventCircularPool.getInstance1(newMotionGesture);
        event.setPreviousPoint(this.previous);
        event.setCurrentPoint(current);
        this.scrolledMotionGesturesHandler.fireEvent(event);
        return true;
   }
   virtual BasicMotionGesturesHandler getMotionGesturesHandler()
   {
        return this.motionGesturesHandler;
   }
};


void MotionGestureRecognizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


