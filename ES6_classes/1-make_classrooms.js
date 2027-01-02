import ClassRoom from './0-classroom.js'; // eslint-disable-line import/extensions

export default function initializeRooms() {
  return [19, 20, 34].map((size) => new ClassRoom(size));
}
