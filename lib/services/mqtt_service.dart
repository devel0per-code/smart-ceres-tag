import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MqttService {
  final client = MqttServerClient('broker.hivemq.com', 'ceres_client');
  Future<void> connect() async {
    client.logging(on: true);
    client.keepAlivePeriod = 20;
    client.onConnected = ()=> print('Connected to MQTT broker');
    client.onDisconnected = ()=> print('Disconnected');
    try{
      await client.connect();
    }catch (e){
      print('Connection failed: $e');
      client.disconnect();}
  }
  void subscribe(String topic){
    client.subscribe(topic, MqttQos.atMostOnce);
  } 

  void publish(String topic, String message){
    final builder = MqttClientPayloadBuilder();
    builder.addString(message);
    client.publishMessage(topic, MqttQos.atMostOnce, builder.payload!);
  }
}