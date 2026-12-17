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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GraphicsStrings"
import "ShapeTypeFactory"
import "PositionStrings"
import "PrimitiveIntUtil"
import "JsonMeJSONObject"
import "BasicArrayListD"
import "BasicArrayList"
import "JsonMeJSONException"
import "JsonMeJSONArray"
import "ShapeType"
import "StringMaker"
import "CommonSeps"

public class SVGAsJSONSimpleLoader : JObject
{
public:
   GraphicsStrings graphicsStrings;
   ShapeTypeFactory shapeTypeFactory;
   JString KEY_SVG;
   JString KEY_X1;
   JString KEY_Y1;
   JString KEY_X2;
   JString KEY_Y2;
   JString KEY_CX;
   JString KEY_CY;
   JString KEY_R;
   JString KEY_X;
   JString KEY_Y;
   JString ERROR_PARSE_SVG_JSON;
   JString ERROR_MISSING_KEY_PREFIX;
   JString ERROR_INVALID_NUMBER_PREFIX;
   JString ERROR_EXPECTED_OBJECT_PREFIX;
   int * * EMPTY_POINTS;
   int * SHAPE_SEPARATOR;
   int CIRCLE_SEGMENTS;

   void jfields_SVGAsJSONSimpleLoader()
   {
      PositionStrings jtemp1;
      PositionStrings jtemp2;
    this.graphicsStrings = GraphicsStrings_getInstance();
    this.shapeTypeFactory = ShapeTypeFactory_getInstance();
    this.KEY_SVG = JR_lit("svg");
    this.KEY_X1 = JR_lit("x1");
    this.KEY_Y1 = JR_lit("y1");
    this.KEY_X2 = JR_lit("x2");
    this.KEY_Y2 = JR_lit("y2");
    this.KEY_CX = JR_lit("cx");
    this.KEY_CY = JR_lit("cy");
    this.KEY_R = JR_lit("r");
    jtemp1 = PositionStrings_getInstance();
    this.KEY_X = jtemp1.X;
    jtemp2 = PositionStrings_getInstance();
    this.KEY_Y = jtemp2.Y;
    this.ERROR_PARSE_SVG_JSON = JR_lit("Unable to parse SVG JSON");
    this.ERROR_MISSING_KEY_PREFIX = JR_lit("Missing key: ");
    this.ERROR_INVALID_NUMBER_PREFIX = JR_lit("Invalid number for key: ");
    this.ERROR_EXPECTED_OBJECT_PREFIX = JR_lit("Expected object for: ");
    this.EMPTY_POINTS = (void *)(PrimitiveIntUtil_getTwoDimensionalArrayInstance());
    this.SHAPE_SEPARATOR = ((int *) JR_arrayOfInt(sizeof(int), 2, 1000, 1000));
    this.CIRCLE_SEGMENTS = 16;
   }

   SVGAsJSONSimpleLoader jinit_SVGAsJSONSimpleLoader_0()
   {
      jinit_JObject_0();
      jfields_SVGAsJSONSimpleLoader();
      return this;
   }
   virtual int * * load(JString svgAsJson)
   {
        if (svgAsJson == null) {
            return this.EMPTY_POINTS;
        }
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JsonMeJSONObject root;
            JObject svgValue;
            JsonMeJSONObject svg;
            BasicArrayList pointVector;
            JObject * objectArray;
            int size;
            root = (JsonMeJSONObject { }).jinit_JsonMeJSONObject_1_String(svgAsJson);
            svgValue = root.opt(this.KEY_SVG);
            svg = (svgValue == null ? root : this.asObject(svgValue, this.KEY_SVG));
            pointVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            objectArray = (void *)(svg.keysAsArray());
            size = JR_len(objectArray);
            { int index; for (index = 0; index < size; index++) {
                JString key;
                JObject value;
                key = ((JString)(objectArray[JR_index((void *)(objectArray), index)]));
                value = svg.opt(key);
                if (JR_equals(this.shapeTypeFactory.KEY_LINE, key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.LINE);
                } else if (this.shapeTypeFactory.equals(key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.CIRCLE);
                } else if (JR_equals(this.shapeTypeFactory.KEY_RECT, key) || JR_equals(this.shapeTypeFactory.KEY_RECTANGLE, key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.RECTANGLE);
                }
            } }
            { int * * jreturnValue = this.toPoints(pointVector); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(JsonMeJSONException))) {
            JsonMeJSONException e = (JsonMeJSONException)jcaught1;
            JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_2(this.ERROR_PARSE_SVG_JSON, e));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void addShapes(BasicArrayList pointVector, JObject value, ShapeType shapeType)
   {
        if (JR_isA(value, class(JsonMeJSONArray))) {
            JsonMeJSONArray array;
            int size;
            array = ((JsonMeJSONArray)(value));
            size = array.length();
            { int index; for (index = 0; index < size; index++) {
                this.addShape(pointVector, array.opt(index), shapeType);
            } }
        } else {
            this.addShape(pointVector, value, shapeType);
        }
   }
   void addShape(BasicArrayList pointVector, JObject value, ShapeType shapeType)
   {
        JsonMeJSONObject shape;
        shape = this.asObject(value, shapeType.getName());
        if (shapeType == this.shapeTypeFactory.LINE) {
            this.addLine(pointVector, shape);
        } else if (shapeType == this.shapeTypeFactory.CIRCLE) {
            this.addCircle(pointVector, shape);
        } else {
            this.addRectangle(pointVector, shape);
        }
   }
   void addLine(BasicArrayList pointVector, JsonMeJSONObject line)
   {
        this.addPoint(pointVector, this.readInt_2(line, this.KEY_X1), this.readInt_2(line, this.KEY_Y1));
        this.addPoint(pointVector, this.readInt_2(line, this.KEY_X2), this.readInt_2(line, this.KEY_Y2));
        this.addSeparator(pointVector);
   }
   void addCircle(BasicArrayList pointVector, JsonMeJSONObject circle)
   {
        int cx;
        int cy;
        int radius;
        cx = this.readInt_2(circle, this.KEY_CX);
        cy = this.readInt_2(circle, this.KEY_CY);
        radius = this.readInt_2(circle, this.KEY_R);
        { int index; for (index = 0; index <= this.CIRCLE_SEGMENTS; index++) {
            double angle;
            int x;
            int y;
            angle = (Math_PI * 2.0 * ((double) index)) / ((double) this.CIRCLE_SEGMENTS);
            x = ((int) ((int64) floor((((double) cx) + (cos(angle) * ((double) radius))) + 0.5)));
            y = ((int) ((int64) floor((((double) cy) + (sin(angle) * ((double) radius))) + 0.5)));
            this.addPoint(pointVector, x, y);
        } }
        this.addSeparator(pointVector);
   }
   void addRectangle(BasicArrayList pointVector, JsonMeJSONObject rectangle)
   {
        int x;
        int y;
        int width;
        int height;
        x = this.readInt_3(rectangle, this.KEY_X, 0);
        y = this.readInt_3(rectangle, this.KEY_Y, 0);
        width = this.readInt_2(rectangle, this.graphicsStrings.WIDTH);
        height = this.readInt_2(rectangle, this.graphicsStrings.HEIGHT);
        this.addPoint(pointVector, x, y);
        this.addPoint(pointVector, x + width, y);
        this.addPoint(pointVector, x + width, y + height);
        this.addPoint(pointVector, x, y + height);
        this.addPoint(pointVector, x, y);
        this.addSeparator(pointVector);
   }
   void addPoint(BasicArrayList pointVector, int x, int y)
   {
        pointVector.add((void *)(((int *) JR_arrayOfInt(sizeof(int), 2, x, y))));
   }
   void addSeparator(BasicArrayList pointVector)
   {
        pointVector.add((void *)(((int *) JR_arrayOfInt(sizeof(int), 2, this.SHAPE_SEPARATOR[JR_index((void *)(this.SHAPE_SEPARATOR), 0)], this.SHAPE_SEPARATOR[JR_index((void *)(this.SHAPE_SEPARATOR), 1)]))));
   }
   int readInt_2(JsonMeJSONObject anyType, JString key)
   {
        JObject value;
        value = anyType.get_(key);
        if (value == null) {
            JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_1(JR_concat(JR_ofString(this.ERROR_MISSING_KEY_PREFIX), JR_ofString(key))));
        }
        return this.toInt(value, key);
   }
   int readInt_3(JsonMeJSONObject anyType, JString key, int defaultValue)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (anyType.has(key)) {
                JObject value;
                value = anyType.get_(key);
                { int jreturnValue = this.toInt(value, key); JR_pop(&jtry2); return jreturnValue; }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            e.printStackTrace();
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
        return defaultValue;
   }
   int toInt(JObject value, JString key)
   {
        if (JR_isA(value, class(Number))) {
            return ((int) ((int64) floor(((((Number)(value))).doubleValue()) + 0.5)));
        }
        if (JR_isA(value, class(JString))) {
            return ((int) ((int64) floor((Double_parseDouble(((JString)(value)))) + 0.5)));
        }
        JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_1(JR_concat(JR_ofString(this.ERROR_INVALID_NUMBER_PREFIX), JR_ofString(key))));
   }
   JsonMeJSONObject asObject(JObject value, JString name)
   {
        if (JR_isA(value, class(JsonMeJSONObject))) {
            return ((JsonMeJSONObject)(value));
        }
        JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_1(JR_concat(JR_ofString(this.ERROR_EXPECTED_OBJECT_PREFIX), JR_ofString(name))));
   }
   int * * toPoints(BasicArrayList pointVector)
   {
        int * * points;
        if (pointVector.size() == 0) {
            return this.EMPTY_POINTS;
        }
        points = ((int * *) JR_newArray2(sizeof(int), 2, pointVector.size(), 2));
        { int index; for (index = 0; index < pointVector.size(); index++) {
            int * point;
            point = ((int *)(pointVector.get_(index)));
            points[JR_index((void *)(points), index)] = point;
        } }
        return points;
   }
};

SVGAsJSONSimpleLoader SVGAsJSONSimpleLoader_instance;

void SVGAsJSONSimpleLoader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SVGAsJSONSimpleLoader_instance = (SVGAsJSONSimpleLoader { }).jinit_SVGAsJSONSimpleLoader_0();
}

SVGAsJSONSimpleLoader SVGAsJSONSimpleLoader_getInstance()
{
        return (SVGAsJSONSimpleLoader_jclinit(), SVGAsJSONSimpleLoader_instance);
}

void SVGAsJSONSimpleLoader_main_(JString * args)
{
      SVGAsJSONSimpleLoader jtemp3;
      CommonSeps jtemp4;
        JString svgAsJson;
        int * * points;
        StringMaker stringBuilder;
        int size;
        svgAsJson = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("{\"svg\": {\n")), JR_ofString(JR_lit("    \"rect\": {\n")))), JR_ofString(JR_lit("        \"width\": 20,\n")))), JR_ofString(JR_lit("        \"fill\": \"#008c00\",\n")))), JR_ofString(JR_lit("        \"height\": 20\n")))), JR_ofString(JR_lit("    },\n")))), JR_ofString(JR_lit("    \"xmlns\": \"http://www.w3.org/2000/svg\",\n")))), JR_ofString(JR_lit("    \"width\": 20,\n")))), JR_ofString(JR_lit("    \"height\": 20\n")))), JR_ofString(JR_lit("}}\n")));
        jtemp3 = SVGAsJSONSimpleLoader_getInstance();
        points = (void *)(jtemp3.load(svgAsJson));
        stringBuilder = (StringMaker { }).jinit_StringMaker_0();
        size = JR_len(points);
        { int index; for (index = 0; index < size; index++) {
            int size2;
            size2 = JR_len(points[JR_index((void *)(points), index)]);
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                stringBuilder.appendint(((int) points[JR_index((void *)(points), index)][index2]));
                jtemp4 = CommonSeps_getInstance();
                stringBuilder.append(jtemp4.COMMA);
            } }
        } }
        JR_println(JR_ofString(stringBuilder.toString()));
}


