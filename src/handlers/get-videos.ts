import type { APIGatewayProxyHandler } from 'aws-lambda';


export const handler: APIGatewayProxyHandler = async () => {
  // TODO: Fetch videos from a data source (e.g., database, S3, etc.)
  const videos = [
    {
      id: '1',
      title: 'Sample Video 1',
      url: 'https://example.com/video1.mp4',
    },
    {
      id: '2',
      title: 'Sample Video 2',
      url: 'https://example.com/video2.mp4',
    },
  ];

  return {
    statusCode: 200,
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(videos),
  };
};
